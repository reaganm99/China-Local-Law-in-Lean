import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第二十二条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_2dca31dee04a_22 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_2dca31dee04a_22 (e : Evidence) :
    review check_2dca31dee04a_22 e = .met ↔ fulfilled check_2dca31dee04a_22 e :=
  met_iff check_2dca31dee04a_22 e
example : tests check_2dca31dee04a_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十七条（节选）　市人民代表大会常务委员会分组会议审议地方性法规案，提案人应当派人听取意见，
派员职责核对
-/
def check_2dca31dee04a_37 : Rule := ⟨"市人民代表大会常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_2dca31dee04a_37 (e : Evidence) :
    review check_2dca31dee04a_37 e = .met ↔ fulfilled check_2dca31dee04a_37 e :=
  met_iff check_2dca31dee04a_37 e
example : tests check_2dca31dee04a_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第四十七条（节选）　常务委员会应当推动基层立法联系点与人大代表联络站融合发展，
推动职责核对
-/
def check_2dca31dee04a_47 : Rule := ⟨"常务委员会", .promotion, "推动", "基层立法联系点与人大代表联络站融合发展"⟩
theorem rule_2dca31dee04a_47 (e : Evidence) :
    review check_2dca31dee04a_47 e = .met ↔ fulfilled check_2dca31dee04a_47 e :=
  met_iff check_2dca31dee04a_47 e
example : tests check_2dca31dee04a_47 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第十三条（节选）　市、区人民政府应当支持本市市场主体依托工业互联网平台与产业链上下游中小微企业协同合作，
支持职责核对
-/
def check_72e00d8bb50e_13 : Rule := ⟨"市、区人民政府", .assistance, "支持", "本市市场主体依托工业互联网平台与产业链上下游中小微企业协同合作"⟩
theorem rule_72e00d8bb50e_13 (e : Evidence) :
    review check_72e00d8bb50e_13 e = .met ↔ fulfilled check_72e00d8bb50e_13 e :=
  met_iff check_72e00d8bb50e_13 e
example : tests check_72e00d8bb50e_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第十六条（节选）　负有安全生产监督管理职责的部门，应当加强对本行业货运源头单位落实货物装载配载安全生产管理职责情况的监督检查；
加强工作力度核对
-/
def check_55ea5c3b1fac_16 : Rule := ⟨"负有安全生产监督管理职责的部门，", .strengthen, "加强", "对本行业货运源头单位落实货物装载配载安全生产管理职责情况的监督检查"⟩
theorem rule_55ea5c3b1fac_16 (e : Evidence) :
    review check_55ea5c3b1fac_16 e = .met ↔ fulfilled check_55ea5c3b1fac_16 e :=
  met_iff check_55ea5c3b1fac_16 e
example : tests check_55ea5c3b1fac_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
