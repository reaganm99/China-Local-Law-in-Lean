import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第六条（节选）　村民委员会、居民委员会和业主委员会、物业服务人应当做好下列工作：（一）协助收集有关养犬信息；（二）组织制定文明养犬公约并监督执行；
列举前两项分别核对
-/
def check_72b2bba249e7_6 : Rule :=
  ⟨"村民委员会、居民委员会和业主委员会、物业服务人应当做好下列工作", .must, "协助收集有关养犬信息", "组织制定文明养犬公约并监督执行"⟩
theorem rule_72b2bba249e7_6 (e : Evidence) (i : Position) :
    review check_72b2bba249e7_6 e i = .fulfilled ↔
    e.applies check_72b2bba249e7_6 i (words check_72b2bba249e7_6 i) = .yes ∧
    e.fact check_72b2bba249e7_6 i (words check_72b2bba249e7_6 i) = .yes :=
  positive_iff check_72b2bba249e7_6 e i
example : tests check_72b2bba249e7_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三条（节选）　包括：（一）黄帝传说故事、木兰传说等传统口头文学以及作为其载体的陕北方言；（二）黄帝陵祭典、陕北过大年等传统礼仪、节庆；
列举前两项归类核对
-/
def check_1a8d9de1585a_3 : Rule :=
  ⟨"包括", .member, "黄帝传说故事、木兰传说等传统口头文学以及作为其载体的陕北方言", "黄帝陵祭典、陕北过大年等传统礼仪、节庆"⟩
theorem rule_1a8d9de1585a_3 (e : Evidence) (i : Position) :
    review check_1a8d9de1585a_3 e i = .listed ↔
    e.applies check_1a8d9de1585a_3 i (words check_1a8d9de1585a_3 i) = .yes ∧
    e.fact check_1a8d9de1585a_3 i (words check_1a8d9de1585a_3 i) = .yes :=
  positive_iff check_1a8d9de1585a_3 e i
example : tests check_1a8d9de1585a_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
