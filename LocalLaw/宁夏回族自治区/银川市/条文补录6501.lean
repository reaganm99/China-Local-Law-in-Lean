import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第五条（节选）　规定本市行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_008ac7551bd8_5 : Rule :=
  ⟨"规定本市行政区域特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_008ac7551bd8_5 (e : Evidence) :
    review check_008ac7551bd8_5 e = .matched ↔ confirmed check_008ac7551bd8_5 e :=
  matched_iff check_008ac7551bd8_5 e
example : tests check_008ac7551bd8_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第十二条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_008ac7551bd8_12 : Rule :=
  ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_008ac7551bd8_12 (e : Evidence) :
    review check_008ac7551bd8_12 e = .matched ↔ confirmed check_008ac7551bd8_12 e :=
  matched_iff check_008ac7551bd8_12 e
example : tests check_008ac7551bd8_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二十七条（节选）　常务委员会审议通过的法规解释，报请自治区人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_008ac7551bd8_27 : Rule :=
  ⟨"常务委员会审议通过的法规解释，报请自治区人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_008ac7551bd8_27 (e : Evidence) :
    review check_008ac7551bd8_27 e = .matched ↔ confirmed check_008ac7551bd8_27 e :=
  matched_iff check_008ac7551bd8_27 e
example : tests check_008ac7551bd8_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第十条（节选）　养护单位或个人发现古树名木受到损害或者长势衰弱的现象，应及时报告古树名木管理部门，由古树名木管理部门组织指导抢救、复壮。
明示承办与办理环节
-/
def check_43ae04c9d50b_10 : Rule :=
  ⟨"养护单位或个人发现古树名木受到损害或者长势衰弱的现象，应及时报告古树名木管理部门，", false, .department, "古树名木管理部门", .operation, "组织指导抢救、复壮"⟩
theorem rule_43ae04c9d50b_10 (e : Evidence) :
    review check_43ae04c9d50b_10 e = .matched ↔ confirmed check_43ae04c9d50b_10 e :=
  matched_iff check_43ae04c9d50b_10 e
example : tests check_43ae04c9d50b_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第十八条（节选）　违反本条例规定，不按技术规范养护管理或者发现古树名木受到损害或生长衰弱的现象，没有及时向古树名木管理部门报告的，由古树名木管理部门责令改正；
明示承办与办理环节
-/
def check_43ae04c9d50b_18 : Rule :=
  ⟨"违反本条例规定，不按技术规范养护管理或者发现古树名木受到损害或生长衰弱的现象，没有及时向古树名木管理部门报告的，", false, .department, "古树名木管理部门", .order, "责令改正"⟩
theorem rule_43ae04c9d50b_18 (e : Evidence) :
    review check_43ae04c9d50b_18 e = .matched ↔ confirmed check_43ae04c9d50b_18 e :=
  matched_iff check_43ae04c9d50b_18 e
example : tests check_43ae04c9d50b_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第二十三条（节选）　古树名木损失的鉴定办法由市古树名木管理部门制定。
明示承办与办理环节
-/
def check_43ae04c9d50b_23 : Rule :=
  ⟨"古树名木损失的鉴定办法", false, .department, "市古树名木管理部门", .drafting, "制定"⟩
theorem rule_43ae04c9d50b_23 (e : Evidence) :
    review check_43ae04c9d50b_23 e = .matched ↔ confirmed check_43ae04c9d50b_23 e :=
  matched_iff check_43ae04c9d50b_23 e
example : tests check_43ae04c9d50b_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第二十五条（节选）　村民在镇和村庄规划区内建设住宅需要申请宅基地的，应当先向村民委员会提出，经村民会议或者村民委员会同意，报乡（镇）人民政府审核，由县级人民政府批准。
明示承办与办理环节
-/
def check_1b8f1ea5abd0_25 : Rule :=
  ⟨"村民在镇和村庄规划区内建设住宅需要申请宅基地的，应当先向村民委员会提出，经村民会议或者村民委员会同意，报乡（镇）人民政府审核，", false, .government, "县级人民政府", .approval, "批准"⟩
theorem rule_1b8f1ea5abd0_25 (e : Evidence) :
    review check_1b8f1ea5abd0_25 e = .matched ↔ confirmed check_1b8f1ea5abd0_25 e :=
  matched_iff check_1b8f1ea5abd0_25 e
example : tests check_1b8f1ea5abd0_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第十三条（节选）　供热特许经营具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_7643bc850a98_13 : Rule :=
  ⟨"供热特许经营具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_7643bc850a98_13 (e : Evidence) :
    review check_7643bc850a98_13 e = .matched ↔ confirmed check_7643bc850a98_13 e :=
  matched_iff check_7643bc850a98_13 e
example : tests check_7643bc850a98_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第三十九条（节选）　违反本条例规定，未取得营业执照，擅自从事房地产开发经营的，由市场监管主管部门责令停止房地产开发经营活动，
明示承办与办理环节
-/
def check_1b968d79ad37_39 : Rule :=
  ⟨"违反本条例规定，未取得营业执照，擅自从事房地产开发经营的，", false, .department, "市场监管主管部门", .order, "责令停止房地产开发经营活动"⟩
theorem rule_1b968d79ad37_39 (e : Evidence) :
    review check_1b968d79ad37_39 e = .matched ↔ confirmed check_1b968d79ad37_39 e :=
  matched_iff check_1b968d79ad37_39 e
example : tests check_1b968d79ad37_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十三条（节选）　安全保护区的具体范围由管廊运营单位制定方案，
明示承办与办理环节
-/
def check_bf4c1a855f11_33 : Rule :=
  ⟨"安全保护区的具体范围", false, .unit, "管廊运营单位", .drafting, "制定方案"⟩
theorem rule_bf4c1a855f11_33 (e : Evidence) :
    review check_bf4c1a855f11_33 e = .matched ↔ confirmed check_bf4c1a855f11_33 e :=
  matched_iff check_bf4c1a855f11_33 e
example : tests check_bf4c1a855f11_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第四十一条（节选）　违反本条例规定，国家机关办公建筑和其他公共建筑的所有权人或者使用权人未如实报告年度建筑能源消耗情况的，由县级以上人民政府机关事务管理等相关部门责令限期改正；
明示承办与办理环节
-/
def check_7a9044e63150_41 : Rule :=
  ⟨"违反本条例规定，国家机关办公建筑和其他公共建筑的所有权人或者使用权人未如实报告年度建筑能源消耗情况的，", false, .department, "县级以上人民政府机关事务管理等相关部门", .order, "责令限期改正"⟩
theorem rule_7a9044e63150_41 (e : Evidence) :
    review check_7a9044e63150_41 e = .matched ↔ confirmed check_7a9044e63150_41 e :=
  matched_iff check_7a9044e63150_41 e
example : tests check_7a9044e63150_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文节选
第七条（节选）　在乱涂写、乱刻画、乱张贴的信息中标明通信号码的，县（区、市）城市管理部门在调查取证和甄别核实后，报市城市管理部门审核，由市城市管理部门出具通知书并附有关证据材料，
明示承办与办理环节
-/
def check_c15825dd3461_7 : Rule :=
  ⟨"在乱涂写、乱刻画、乱张贴的信息中标明通信号码的，县（区、市）城市管理部门在调查取证和甄别核实后，报市城市管理部门审核，", false, .department, "市城市管理部门", .operation, "出具通知书并附有关证据材料"⟩
theorem rule_c15825dd3461_7 (e : Evidence) :
    review check_c15825dd3461_7 e = .matched ↔ confirmed check_c15825dd3461_7 e :=
  matched_iff check_c15825dd3461_7 e
example : tests check_c15825dd3461_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《银川市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d
原文节选
第五条（节选）　荣誉市民证书和证章由市人民政府统一制作，
明示承办与办理环节
-/
def check_a1a482f196f5_5 : Rule :=
  ⟨"荣誉市民证书和证章", false, .government, "市人民政府", .drafting, "统一制作"⟩
theorem rule_a1a482f196f5_5 (e : Evidence) :
    review check_a1a482f196f5_5 e = .matched ↔ confirmed check_a1a482f196f5_5 e :=
  matched_iff check_a1a482f196f5_5 e
example : tests check_a1a482f196f5_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十条（节选）　违反本条例第十一条规定，由市文物行政部门责令改正，
明示承办与办理环节
-/
def check_00cc04e32c86_20 : Rule :=
  ⟨"违反本条例第十一条规定，", false, .department, "市文物行政部门", .order, "责令改正"⟩
theorem rule_00cc04e32c86_20 (e : Evidence) :
    review check_00cc04e32c86_20 e = .matched ↔ confirmed check_00cc04e32c86_20 e :=
  matched_iff check_00cc04e32c86_20 e
example : tests check_00cc04e32c86_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十三条（节选）　擅自进行影视拍摄活动、拓印的，由市文物行政部门责令停止拍摄、拓印，
明示承办与办理环节
-/
def check_00cc04e32c86_23 : Rule :=
  ⟨"擅自进行影视拍摄活动、拓印的，", false, .department, "市文物行政部门", .order, "责令停止拍摄、拓印"⟩
theorem rule_00cc04e32c86_23 (e : Evidence) :
    review check_00cc04e32c86_23 e = .matched ↔ confirmed check_00cc04e32c86_23 e :=
  matched_iff check_00cc04e32c86_23 e
example : tests check_00cc04e32c86_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第十四条（节选）　青年志愿者组织的有关证件、奖章、证书、标志的式样、制作、使用及管理办法由市青年志愿者协会统一规定。
明示承办与办理环节
-/
def check_c05034812ede_14 : Rule :=
  ⟨"青年志愿者组织的有关证件、奖章、证书、标志的式样、制作、使用及管理办法", false, .organization, "市青年志愿者协会", .decision, "统一规定"⟩
theorem rule_c05034812ede_14 (e : Evidence) :
    review check_c05034812ede_14 e = .matched ↔ confirmed check_c05034812ede_14 e :=
  matched_iff check_c05034812ede_14 e
example : tests check_c05034812ede_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
