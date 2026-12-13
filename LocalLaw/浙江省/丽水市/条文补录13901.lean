import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第六十三条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构会同市有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
指定主体共同办理的核对
-/
def check_e412f7978218_63 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", "市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", "会同市有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .coordination⟩
theorem rule_e412f7978218_63 (e : Evidence) :
    completed check_e412f7978218_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_e412f7978218_63.scope = .yes ∧
    e.identity check_e412f7978218_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e412f7978218_63.office check_e412f7978218_63.task = .yes ∧
    e.recorded check_e412f7978218_63.office check_e412f7978218_63.task = .yes ∧ routeCheck check_e412f7978218_63.route e = .yes :=
  completed_iff check_e412f7978218_63 e
example : tests check_e412f7978218_63 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第十七条（节选）　综合行政执法部门在收到养犬登记申办材料后进行审核。
指定主体实际经办的核对
-/
def check_839a5fcdf7d8_17 : Rule :=
  ⟨"综合行政执法部门", "综合行政执法部门", "在收到养犬登记申办材料后进行审核", .routine⟩
theorem rule_839a5fcdf7d8_17 (e : Evidence) :
    completed check_839a5fcdf7d8_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_839a5fcdf7d8_17.scope = .yes ∧
    e.identity check_839a5fcdf7d8_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_839a5fcdf7d8_17.office check_839a5fcdf7d8_17.task = .yes ∧
    e.recorded check_839a5fcdf7d8_17.office check_839a5fcdf7d8_17.task = .yes ∧ routeCheck check_839a5fcdf7d8_17.route e = .yes :=
  completed_iff check_839a5fcdf7d8_17 e
example : tests check_839a5fcdf7d8_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第六条（节选）　丽水经济技术开发区管理委员会根据市人民政府赋予的职责做好居家养老服务工作。
指定主体实际经办的核对
-/
def check_30d928cca349_6 : Rule :=
  ⟨"丽水经济技术开发区管理委员会", "丽水经济技术开发区管理委员会", "根据市人民政府赋予的职责做好居家养老服务工作", .routine⟩
theorem rule_30d928cca349_6 (e : Evidence) :
    completed check_30d928cca349_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_30d928cca349_6.scope = .yes ∧
    e.identity check_30d928cca349_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30d928cca349_6.office check_30d928cca349_6.task = .yes ∧
    e.recorded check_30d928cca349_6.office check_30d928cca349_6.task = .yes ∧ routeCheck check_30d928cca349_6.route e = .yes :=
  completed_iff check_30d928cca349_6 e
example : tests check_30d928cca349_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三十八条（节选）　支持和引导居家养老服务机构建立养老服务行业协会，加强行业自律和诚信建设，制定实施行业服务规范和职业道德准则，推动养老服务质量规范的实施，提升养老服务质量，协调解决养老服务纠纷。
指定主体实际经办的核对
-/
def check_30d928cca349_38 : Rule :=
  ⟨"支持和引导居家养老服务机构", "支持和引导居家养老服务机构", "建立养老服务行业协会，加强行业自律和诚信建设，制定实施行业服务规范和职业道德准则，推动养老服务质量规范的实施，提升养老服务质量，协调解决养老服务纠纷", .routine⟩
theorem rule_30d928cca349_38 (e : Evidence) :
    completed check_30d928cca349_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_30d928cca349_38.scope = .yes ∧
    e.identity check_30d928cca349_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30d928cca349_38.office check_30d928cca349_38.task = .yes ∧
    e.recorded check_30d928cca349_38.office check_30d928cca349_38.task = .yes ∧ routeCheck check_30d928cca349_38.route e = .yes :=
  completed_iff check_30d928cca349_38 e
example : tests check_30d928cca349_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
