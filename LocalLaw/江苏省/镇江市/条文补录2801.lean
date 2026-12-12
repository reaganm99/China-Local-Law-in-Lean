import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第五十五条（节选）　对未成立业主自治组织的保障性住房、政府征收安置房小区，街道办镇政府应当指导业主开展自治，
指导职责核对
-/
def check_d7f796a17a9e_55 : Rule := ⟨"对未成立业主自治组织的保障性住房、政府征收安置房小区，街道办镇政府", .assistance, "指导", "业主开展自治"⟩
theorem rule_d7f796a17a9e_55 (e : Evidence) :
    review check_d7f796a17a9e_55 e = .met ↔ fulfilled check_d7f796a17a9e_55 e :=
  met_iff check_d7f796a17a9e_55 e
example : tests check_d7f796a17a9e_55 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第九条（节选）　编制农村公路规划应当听取农村公路沿线村民委员会、居民委员会、学校、企业等组织的意见；
听取职责核对
-/
def check_55469f52a95f_9 : Rule := ⟨"编制农村公路规划", .procedure, "听取", "农村公路沿线村民委员会、居民委员会、学校、企业等组织的意见"⟩
theorem rule_55469f52a95f_9 (e : Evidence) :
    review check_55469f52a95f_9 e = .met ↔ fulfilled check_55469f52a95f_9 e :=
  met_iff check_55469f52a95f_9 e
example : tests check_55469f52a95f_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第二十三条（节选）　镇人民政府、街道办事处和村民委员会、居民委员会应当组织对辖区内农村公路的巡查，
组织职责核对
-/
def check_55469f52a95f_23 : Rule := ⟨"镇人民政府、街道办事处和村民委员会、居民委员会", .coordination, "组织", "对辖区内农村公路的巡查"⟩
theorem rule_55469f52a95f_23 (e : Evidence) :
    review check_55469f52a95f_23 e = .met ↔ fulfilled check_55469f52a95f_23 e :=
  met_iff check_55469f52a95f_23 e
example : tests check_55469f52a95f_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第二十一条（节选）　代表应当听取人民群众的意见和建议，
听取职责核对
-/
def check_a006f5967c82_21 : Rule := ⟨"代表", .procedure, "听取", "人民群众的意见和建议"⟩
theorem rule_a006f5967c82_21 (e : Evidence) :
    review check_a006f5967c82_21 e = .met ↔ fulfilled check_a006f5967c82_21 e :=
  met_iff check_a006f5967c82_21 e
example : tests check_a006f5967c82_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第二十二条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a006f5967c82_22 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a006f5967c82_22 (e : Evidence) :
    review check_a006f5967c82_22 e = .met ↔ fulfilled check_a006f5967c82_22 e :=
  met_iff check_a006f5967c82_22 e
example : tests check_a006f5967c82_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第三十六条（节选）　常务委员会分组审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a006f5967c82_36 : Rule := ⟨"常务委员会分组审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a006f5967c82_36 (e : Evidence) :
    review check_a006f5967c82_36 e = .met ↔ fulfilled check_a006f5967c82_36 e :=
  met_iff check_a006f5967c82_36 e
example : tests check_a006f5967c82_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第十六条（节选）　市人民政府和丹阳市、句容市等相关县级市（区）人民政府应当支持南朝文化展示场馆、南朝陵墓石刻考古遗址公园以及数字化展示平台等建设，
支持职责核对
-/
def check_c90b427a2c0c_16 : Rule := ⟨"市人民政府和丹阳市、句容市等相关县级市（区）人民政府", .assistance, "支持", "南朝文化展示场馆、南朝陵墓石刻考古遗址公园以及数字化展示平台等建设"⟩
theorem rule_c90b427a2c0c_16 (e : Evidence) :
    review check_c90b427a2c0c_16 e = .met ↔ fulfilled check_c90b427a2c0c_16 e :=
  met_iff check_c90b427a2c0c_16 e
example : tests check_c90b427a2c0c_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第三十五条（节选）　房屋使用人、与危险房屋相邻的房屋安全责任人，应当配合危险房屋治理工作。
配合职责核对
-/
def check_c5fafa6f8ab2_35 : Rule := ⟨"房屋使用人、与危险房屋相邻的房屋安全责任人，", .assistance, "配合", "危险房屋治理工作"⟩
theorem rule_c5fafa6f8ab2_35 (e : Evidence) :
    review check_c5fafa6f8ab2_35 e = .met ↔ fulfilled check_c5fafa6f8ab2_35 e :=
  met_iff check_c5fafa6f8ab2_35 e
example : tests check_c5fafa6f8ab2_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第六条（节选）　市、辖市（区）人民政府应当鼓励、支持社会团体、高等学校、研究机构、企业事业单位和个人等社会各方面力量参与非遗代表性传承人的传承、传播活动。
鼓励支持职责核对
-/
def check_7da007a04c20_6 : Rule := ⟨"市、辖市（区）人民政府", .combined, "鼓励、支持", "社会团体、高等学校、研究机构、企业事业单位和个人等社会各方面力量参与非遗代表性传承人的传承、传播活动"⟩
theorem rule_7da007a04c20_6 (e : Evidence) :
    review check_7da007a04c20_6 e = .met ↔ fulfilled check_7da007a04c20_6 e :=
  met_iff check_7da007a04c20_6 e
example : tests check_7da007a04c20_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第七条（节选）　市、辖市（区）人民政府应当鼓励、支持非遗代表性传承人对具备生产性保护条件的非物质文化遗产项目进行生产性保护。
鼓励支持职责核对
-/
def check_7da007a04c20_7 : Rule := ⟨"市、辖市（区）人民政府", .combined, "鼓励、支持", "非遗代表性传承人对具备生产性保护条件的非物质文化遗产项目进行生产性保护"⟩
theorem rule_7da007a04c20_7 (e : Evidence) :
    review check_7da007a04c20_7 e = .met ↔ fulfilled check_7da007a04c20_7 e :=
  met_iff check_7da007a04c20_7 e
example : tests check_7da007a04c20_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
