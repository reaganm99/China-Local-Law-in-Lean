import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第六条（节选）　依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》
明示文件的援引方式与条款定位
-/
def namedReference_b609e7393bec_6 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国全国人民代表大会和地方各级人民代表大会选举法" "" = some true)
theorem rule_b609e7393bec_6 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_b609e7393bec_6 m "依照" r = true ↔ r m "依照" "中华人民共和国全国人民代表大会和地方各级人民代表大会选举法" "" = some true := by simp [namedReference_b609e7393bec_6]
example : namedReference_b609e7393bec_6 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国全国人民代表大会和地方各级人民代表大会选举法" && c == "")) = true := by decide
example : namedReference_b609e7393bec_6 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_b609e7393bec_6 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_b609e7393bec_6 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第一条（节选）　根据《中华人民共和国国防教育法》
明示文件的援引方式与条款定位
-/
def namedReference_d7341324dec9_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_d7341324dec9_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_d7341324dec9_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_d7341324dec9_1]
example : namedReference_d7341324dec9_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_d7341324dec9_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_d7341324dec9_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_d7341324dec9_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第四十二条（节选）　依照《中华人民共和国未成年人保护法》的规定
明示文件的援引方式与条款定位
-/
def namedReference_b606c4ec4455_42 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国未成年人保护法" "" = some true)
theorem rule_b606c4ec4455_42 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_b606c4ec4455_42 m "依照" r = true ↔ r m "依照" "中华人民共和国未成年人保护法" "" = some true := by simp [namedReference_b606c4ec4455_42]
example : namedReference_b606c4ec4455_42 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国未成年人保护法" && c == "")) = true := by decide
example : namedReference_b606c4ec4455_42 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_b606c4ec4455_42 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_b606c4ec4455_42 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十三条（节选）　按照《吉林省危险废物污染环境防治条例》
明示文件的援引方式与条款定位
-/
def namedReference_116a26f32e0c_23 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "吉林省危险废物污染环境防治条例" "" = some true)
theorem rule_116a26f32e0c_23 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_116a26f32e0c_23 m "依照" r = true ↔ r m "依照" "吉林省危险废物污染环境防治条例" "" = some true := by simp [namedReference_116a26f32e0c_23]
example : namedReference_116a26f32e0c_23 1 "依照" (fun i _ t c => some (i == 1 && t == "吉林省危险废物污染环境防治条例" && c == "")) = true := by decide
example : namedReference_116a26f32e0c_23 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_116a26f32e0c_23 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_116a26f32e0c_23 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
