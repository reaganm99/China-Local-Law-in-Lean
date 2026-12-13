import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第三十三条（节选）　自治区人民政府管理专利工作的部门会同同级司法行政部门支持、引导公证机构建立公证存证平台，
会同机构与办理环节
-/
def check_732d5ae21aba_33 : Rule :=
  ⟨"自治区人民政府管理专利工作的部门", "同级司法行政部门支持、引导公证机构", "建立公证存证平台", false⟩
theorem rule_732d5ae21aba_33 (e : Evidence) :
    review check_732d5ae21aba_33 e = .matched ↔ confirmed check_732d5ae21aba_33 e :=
  matched_iff check_732d5ae21aba_33 e
example : tests check_732d5ae21aba_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二十六条（节选）　旗县级以上人民政府人力资源社会保障行政部门会同有关部门制定农民工工资支付、专用账户管理、工资保证金、人工费用和其他工程款分账管理、施工总承包单位代发工资、维权信息公示等制度，
会同机构与办理环节
-/
def check_fc13c1e6f29c_26 : Rule :=
  ⟨"旗县级以上人民政府人力资源社会保障行政部门", "有关部门", "制定农民工工资支付、专用账户管理、工资保证金、人工费用和其他工程款分账管理、施工总承包单位代发工资、维权信息公示等制度", false⟩
theorem rule_fc13c1e6f29c_26 (e : Evidence) :
    review check_fc13c1e6f29c_26 e = .matched ↔ confirmed check_fc13c1e6f29c_26 e :=
  matched_iff check_fc13c1e6f29c_26 e
example : tests check_fc13c1e6f29c_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十三条（节选）　自治区人民政府生态环境主管部门会同发展改革、工业和信息化、住房城乡建设、交通运输、农牧、卫生健康及能源等主管部门推进固体废物产生、收集、贮存、转移、利用、处置等全过程监管和信息化追溯，
会同机构与办理环节
-/
def check_36263f3e8730_43 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "发展改革、工业和信息化、住房城乡建设、交通运输、农牧、卫生健康及能源等主管部门", "推进固体废物产生、收集、贮存、转移、利用、处置等全过程监管和信息化追溯", false⟩
theorem rule_36263f3e8730_43 (e : Evidence) :
    review check_36263f3e8730_43 e = .matched ↔ confirmed check_36263f3e8730_43 e :=
  matched_iff check_36263f3e8730_43 e
example : tests check_36263f3e8730_43 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第二十六条（节选）　自治区人民政府教育行政部门会同体育行政部门统筹规划全区青少年体育赛事，
会同机构与办理环节
-/
def check_35eaa63dfc74_26 : Rule :=
  ⟨"自治区人民政府教育行政部门", "体育行政部门", "统筹规划全区青少年体育赛事", false⟩
theorem rule_35eaa63dfc74_26 (e : Evidence) :
    review check_35eaa63dfc74_26 e = .matched ↔ confirmed check_35eaa63dfc74_26 e :=
  matched_iff check_35eaa63dfc74_26 e
example : tests check_35eaa63dfc74_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第二十八条（节选）　重点用能单位名单由自治区人民政府管理节能工作的部门会同同级统计部门定期向社会公布。
会同机构与办理环节
-/
def check_bba3928a378a_28 : Rule :=
  ⟨"重点用能单位名单由自治区人民政府管理节能工作的部门", "同级统计部门", "定期向社会公布", false⟩
theorem rule_bba3928a378a_28 (e : Evidence) :
    review check_bba3928a378a_28 e = .matched ↔ confirmed check_bba3928a378a_28 e :=
  matched_iff check_bba3928a378a_28 e
example : tests check_bba3928a378a_28 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十条（节选）　守信激励对象的评定办法由自治区人民政府发展改革部门会同有关部门制定，
会同机构与办理环节
-/
def check_e5e4a3629762_30 : Rule :=
  ⟨"守信激励对象的评定办法由自治区人民政府发展改革部门", "有关部门", "制定", false⟩
theorem rule_e5e4a3629762_30 (e : Evidence) :
    review check_e5e4a3629762_30 e = .matched ↔ confirmed check_e5e4a3629762_30 e :=
  matched_iff check_e5e4a3629762_30 e
example : tests check_e5e4a3629762_30 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第十四条（节选）　对使用城市公共供水的用水单位，用水计划由城市节水主管部门会同城市供水主管部门制定。
会同机构与办理环节
-/
def check_ca4ab8dafed7_14 : Rule :=
  ⟨"对使用城市公共供水的用水单位，用水计划由城市节水主管部门", "城市供水主管部门", "制定", false⟩
theorem rule_ca4ab8dafed7_14 (e : Evidence) :
    review check_ca4ab8dafed7_14 e = .matched ↔ confirmed check_ca4ab8dafed7_14 e :=
  matched_iff check_ca4ab8dafed7_14 e
example : tests check_ca4ab8dafed7_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
