class CounterState {
  final int counterA;
  final int counterB;
  final int counterC;

  CounterState(this.counterA,this.counterB,this.counterC);
}

class IcnrementCounter extends CounterState {
  IcnrementCounter(super.counterA,super.counterb,super.counterc);
}

class DecrementCounter extends CounterState {
  DecrementCounter(super.counterA,super.counterb,super.counterc);
}
