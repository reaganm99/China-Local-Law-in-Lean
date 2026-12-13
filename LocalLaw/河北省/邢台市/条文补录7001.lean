import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第三十一条（节选）　逾期不认领的走失犬、无主犬、送交犬和没收犬，经检测合格的，可以由符合法定条件的个人和单位领养。
条件与规范方向核对
-/
def check_b4d157941a6c_31 : Rule :=
  ⟨"逾期不认领的走失犬、无主犬、送交犬和没收犬，经检测合格", .condition, "", .option, "由符合法定条件的个人和单位领养"⟩
theorem rule_b4d157941a6c_31 (e : Evidence) :
    (review check_b4d157941a6c_31 e = .missing ∨ review check_b4d157941a6c_31 e = .prohibited) ↔
    conflict check_b4d157941a6c_31 e := conflict_iff check_b4d157941a6c_31 e
example : tests check_b4d157941a6c_31 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第十三条（节选）　市人民代表大会有关的专门委员会或者常务委员会有关工作机构起草的法规案需经市人民政府有关部门实施的，提请审议时应当附市人民政府有关部门的会签意见。
条件与规范方向核对
-/
def check_fa1053320658_13 : Rule :=
  ⟨"市人民代表大会有关的专门委员会或者常务委员会有关工作机构起草的法规案需经市人民政府有关部门实施", .condition, "提请审议时", .duty, "附市人民政府有关部门的会签意见"⟩
theorem rule_fa1053320658_13 (e : Evidence) :
    (review check_fa1053320658_13 e = .missing ∨ review check_fa1053320658_13 e = .prohibited) ↔
    conflict check_fa1053320658_13 e := conflict_iff check_fa1053320658_13 e
example : tests check_fa1053320658_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第二十八条（节选）　建设工程施工可能影响供热设施安全的，建设单位或者施工单位应当与供热单位协商制定安全保护施工方案，并采取相应的安全保护措施后方可施工。
条件与规范方向核对
-/
def check_80c65d310abd_28 : Rule :=
  ⟨"建设工程施工可能影响供热设施安全", .condition, "建设单位或者施工单位", .duty, "与供热单位协商制定安全保护施工方案，并采取相应的安全保护措施后方可施工"⟩
theorem rule_80c65d310abd_28 (e : Evidence) :
    (review check_80c65d310abd_28 e = .missing ∨ review check_80c65d310abd_28 e = .prohibited) ↔
    conflict check_80c65d310abd_28 e := conflict_iff check_80c65d310abd_28 e
example : tests check_80c65d310abd_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第二十三条（节选）　无法实施原址保护，需要迁移异地保护的，应当报市工业和信息化行政主管部门审查，经市人民政府批准后实施。
条件与规范方向核对
-/
def check_fe9b8ebaac3c_23 : Rule :=
  ⟨"无法实施原址保护，需要迁移异地保护", .condition, "", .duty, "报市工业和信息化行政主管部门审查，经市人民政府批准后实施"⟩
theorem rule_fe9b8ebaac3c_23 (e : Evidence) :
    (review check_fe9b8ebaac3c_23 e = .missing ∨ review check_fe9b8ebaac3c_23 e = .prohibited) ↔
    conflict check_fe9b8ebaac3c_23 e := conflict_iff check_fe9b8ebaac3c_23 e
example : tests check_fe9b8ebaac3c_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
