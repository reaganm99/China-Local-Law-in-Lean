import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第四十三条（节选）　除公路防护、养护需要外，禁止在农村公路建筑控制区范围内新建、改建、扩建建筑物、构筑物。
禁止事项明示除外核对
-/
def check_9104310cc12f_43 : Rule :=
  ⟨"", .ban, "在农村公路建筑控制区范围内新建、改建、扩建建筑物、构筑物", "公路防护、养护需要"⟩
theorem rule_9104310cc12f_43 (e : Evidence) :
    (review check_9104310cc12f_43 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9104310cc12f_43.exception = .yes) ∧
    (review check_9104310cc12f_43 e = ordinary check_9104310cc12f_43.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9104310cc12f_43.exception = .no ∧ e.happened check_9104310cc12f_43.action = .yes) :=
  ⟨exception_iff check_9104310cc12f_43 e, main_iff check_9104310cc12f_43 e⟩
example : tests check_9104310cc12f_43 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第四十五条（节选）　除农业机械因当地田间作业需要外，铁轮车、履带车和其他可能损害公路路面的机具或者车辆不得擅自在农村公路上行驶。
禁止事项明示除外核对
-/
def check_9104310cc12f_45 : Rule :=
  ⟨"铁轮车、履带车和其他可能损害公路路面的机具或者车辆", .ban, "擅自在农村公路上行驶", "农业机械因当地田间作业需要"⟩
theorem rule_9104310cc12f_45 (e : Evidence) :
    (review check_9104310cc12f_45 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9104310cc12f_45.exception = .yes) ∧
    (review check_9104310cc12f_45 e = ordinary check_9104310cc12f_45.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9104310cc12f_45.exception = .no ∧ e.happened check_9104310cc12f_45.action = .yes) :=
  ⟨exception_iff check_9104310cc12f_45 e, main_iff check_9104310cc12f_45 e⟩
example : tests check_9104310cc12f_45 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第六十四条（节选）　除国家和省规定的收费项目外，禁止在开发区内设立收费项目。
禁止事项明示除外核对
-/
def check_1674a4dea68b_64 : Rule :=
  ⟨"", .ban, "在开发区内设立收费项目", "国家和省规定的收费项目"⟩
theorem rule_1674a4dea68b_64 (e : Evidence) :
    (review check_1674a4dea68b_64 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1674a4dea68b_64.exception = .yes) ∧
    (review check_1674a4dea68b_64 e = ordinary check_1674a4dea68b_64.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1674a4dea68b_64.exception = .no ∧ e.happened check_1674a4dea68b_64.action = .yes) :=
  ⟨exception_iff check_1674a4dea68b_64 e, main_iff check_1674a4dea68b_64 e⟩
example : tests check_1674a4dea68b_64 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第二十五条（节选）　个体工商户和个人提供统计资料，应当由本人在统计调查表上签字。统计调查制度规定不需要签字、盖章的除外。
义务事项明示除外核对
-/
def check_13b32714f667_25 : Rule :=
  ⟨"个体工商户和个人提供统计资料，", .duty, "由本人在统计调查表上签字", "统计调查制度规定不需要签字、盖章的"⟩
theorem rule_13b32714f667_25 (e : Evidence) :
    (review check_13b32714f667_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_13b32714f667_25.exception = .yes) ∧
    (review check_13b32714f667_25 e = ordinary check_13b32714f667_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_13b32714f667_25.exception = .no ∧ e.happened check_13b32714f667_25.action = .yes) :=
  ⟨exception_iff check_13b32714f667_25 e, main_iff check_13b32714f667_25 e⟩
example : tests check_13b32714f667_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第十一条（节选）　城市规划区范围内新建民用建筑应当按照绿色建筑标准进行建设，但农民自建住宅除外。
义务事项明示除外核对
-/
def check_9e22f5844bb1_11 : Rule :=
  ⟨"城市规划区范围内新建民用建筑", .duty, "按照绿色建筑标准进行建设", "农民自建住宅"⟩
theorem rule_9e22f5844bb1_11 (e : Evidence) :
    (review check_9e22f5844bb1_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9e22f5844bb1_11.exception = .yes) ∧
    (review check_9e22f5844bb1_11 e = ordinary check_9e22f5844bb1_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9e22f5844bb1_11.exception = .no ∧ e.happened check_9e22f5844bb1_11.action = .yes) :=
  ⟨exception_iff check_9e22f5844bb1_11 e, main_iff check_9e22f5844bb1_11 e⟩
example : tests check_9e22f5844bb1_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
