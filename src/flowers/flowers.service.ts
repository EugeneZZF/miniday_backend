import { Injectable } from "@nestjs/common";

@Injectable()
export class FlowersService {
  findAll(): { name: string; price: number }[] {
    return [
      { name: "Rose", price: 5 },
      { name: "Tulip", price: 3 },
      { name: "Daisy", price: 2 },
    ];
  }
}
