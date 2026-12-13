import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第四十一条（节选）　市人民政府可以根据本条例规定对城市管理事项制定具体管理办法。
可选行为逐份记录核对
-/
def check_44fc5c5e9d0f_41 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例规定对城市管理事项制定具体管理办法"⟩
theorem rule_44fc5c5e9d0f_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_44fc5c5e9d0f_41 s allSeen xs = positive check_44fc5c5e9d0f_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_44fc5c5e9d0f_41 x) ∧
    (review check_44fc5c5e9d0f_41 s allSeen xs = negative check_44fc5c5e9d0f_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_44fc5c5e9d0f_41 xs = .no) :=
  ⟨positive_iff check_44fc5c5e9d0f_41 s allSeen xs, negative_iff check_44fc5c5e9d0f_41 s allSeen xs⟩
example : tests check_44fc5c5e9d0f_41 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十二条（节选）　市、县（市、区）人民政府及有关部门、单位应当科学规划、合理布局、统筹建设市政设施、交通设施、环卫设施、无障碍设施、公益宣传设施和公共文化场所、便民服务场所、流动摊贩经营场所、志愿服务场所等，在设施、场所显著位置设置文明告知、文明提醒、文明规劝等提示牌，为文明行为促进提供便利条件。
义务履行逐份记录核对
-/
def check_75944c281c74_32 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门、单位", .duty, "科学规划、合理布局、统筹建设市政设施、交通设施、环卫设施、无障碍设施、公益宣传设施和公共文化场所、便民服务场所、流动摊贩经营场所、志愿服务场所等，在设施、场所显著位置设置文明告知、文明提醒、文明规劝等提示牌，为文明行为促进提供便利条件"⟩
theorem rule_75944c281c74_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_75944c281c74_32 s allSeen xs = positive check_75944c281c74_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_75944c281c74_32 x) ∧
    (review check_75944c281c74_32 s allSeen xs = negative check_75944c281c74_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_75944c281c74_32 xs = .no) :=
  ⟨positive_iff check_75944c281c74_32 s allSeen xs, negative_iff check_75944c281c74_32 s allSeen xs⟩
example : tests check_75944c281c74_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第十六条（节选）　德阳市、绵竹市人民政府应当集中组织开展绵竹年画民俗文化活动。
义务履行逐份记录核对
-/
def check_2ce8be850ce8_16 : Rule :=
  ⟨"德阳市、绵竹市人民政府", .duty, "集中组织开展绵竹年画民俗文化活动"⟩
theorem rule_2ce8be850ce8_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_2ce8be850ce8_16 s allSeen xs = positive check_2ce8be850ce8_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2ce8be850ce8_16 x) ∧
    (review check_2ce8be850ce8_16 s allSeen xs = negative check_2ce8be850ce8_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2ce8be850ce8_16 xs = .no) :=
  ⟨positive_iff check_2ce8be850ce8_16 s allSeen xs, negative_iff check_2ce8be850ce8_16 s allSeen xs⟩
example : tests check_2ce8be850ce8_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
