#include <iostream>
#include <cmath>
using namespace std;

// ============================================
//       PERCEPTRON CLASS (OOP VERSION)
// ============================================
class Perceptron {
private:
    double w1, w2, b;
    double eta;   // learning rate

public:

    // Constructor
    Perceptron(double lr = 0.1) {
        eta = lr;

        // Initial random weights
        w1 = 0.2;
        w2 = -0.1;
        b  = 0.05;
    }

    // Predict function (sign activation)
    int predict(double x1, double x2) {
        double v = w1 * x1 + w2 * x2 + b;
        return (v > 0) ? 1 : -1;
    }

    // Train function
    void train(double x1[], double x2[], int T[], int N) {

        int total_error = 1;

        while (total_error != 0) {
            total_error = 0;

            for (int i = 0; i < N; i++) {
                int y = predict(x1[i], x2[i]);
                int e = T[i] - y;

                total_error += abs(e);

                // Weight update
                w1 = w1 + eta * e * x1[i];
                w2 = w2 + eta * e * x2[i];
                b  = b  + eta * e;
            }

            cout << "Total error = " << total_error << endl;
        }

        cout << "\nTraining Complete!\n";
    }

    // Show final parameters
    void printWeights() {
        cout << "Final w1 = " << w1 << endl;
        cout << "Final w2 = " << w2 << endl;
        cout << "Final b  = " << b  << endl;
    }
};


// ============================================
//                   MAIN
// ============================================
int main() {

    // ---------- INPUT DATA (7 SAMPLES) ----------
    double x1[7] = { 
        0.21835, 0.14115, 0.37022, 0.31565, 0.36484, 
        0.14913, 0.18474 
    };

    double x2[7] = { 
        0.81884, 0.83535, 0.81110, 0.83101, 0.85180, 
        0.77104, 0.62790 
    };

    int T[7] = { 
        +1, +1, +1, +1, +1, 
        -1, -1 
    };

    // Create Perceptron Object
    Perceptron p(0.1);

    // Train
    p.train(x1, x2, T, 7);

    // Print final weights
    p.printWeights();

    return 0;
}
