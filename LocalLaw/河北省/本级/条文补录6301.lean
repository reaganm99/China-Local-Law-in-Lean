import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第十四条（节选）　对有装卸控制要求的挥发性有机液体，在运输和装卸过程中应当按照规定设立整体或者局部气体收集系统和净化处理装置，
明示办理依据核对
-/
def check_af2fb4a244c4_14 : Rule :=
  ⟨"对有装卸控制要求的挥发性有机液体，在运输和装卸过程中应当", false, "按照规定", "设立整体或者局部气体收集系统和净化处理装置", .rules, false⟩
theorem rule_af2fb4a244c4_14 (e : Evidence) :
    review check_af2fb4a244c4_14 e = .met ↔ observed check_af2fb4a244c4_14 e :=
  met_iff check_af2fb4a244c4_14 e
example : tests check_af2fb4a244c4_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第三十二条（节选）　建立全省统一的地方金融监管服务平台，运用大数据、云计算等现代信息技术，加强相关监管信息数据的交换与整合，做好实时监测、统计分析、风险预警、评估处置、信息发布工作，相关信用信息应当按照规定纳入公共信用信息共享平台。
明示办理依据核对
-/
def check_62e00ae2e86d_32 : Rule :=
  ⟨"建立全省统一的地方金融监管服务平台，运用大数据、云计算等现代信息技术，加强相关监管信息数据的交换与整合，做好实时监测、统计分析、风险预警、评估处置、信息发布工作，相关信用信息应当", false, "按照规定", "纳入公共信用信息共享平台", .rules, false⟩
theorem rule_62e00ae2e86d_32 (e : Evidence) :
    review check_62e00ae2e86d_32 e = .met ↔ observed check_62e00ae2e86d_32 e :=
  met_iff check_62e00ae2e86d_32 e
example : tests check_62e00ae2e86d_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第三十五条（节选）　对餐饮业和单位食堂产生的餐厨垃圾应当按照规定单独收集、存放，
明示办理依据核对
-/
def check_204ded70c591_35 : Rule :=
  ⟨"对餐饮业和单位食堂产生的餐厨垃圾应当", false, "按照规定", "单独收集、存放", .rules, false⟩
theorem rule_204ded70c591_35 (e : Evidence) :
    review check_204ded70c591_35 e = .met ↔ observed check_204ded70c591_35 e :=
  met_iff check_204ded70c591_35 e
example : tests check_204ded70c591_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十一条（节选）　夫妻一方有权向工商行政、不动产登记、车辆登记等部门查询登记在另一方名下的股权、不动产、车辆等夫妻共同所有的财产状况，有关部门应当按照有关规定予以查询并提供书面查询结果。
明示办理依据核对
-/
def check_efb3addc320f_41 : Rule :=
  ⟨"夫妻一方有权向工商行政、不动产登记、车辆登记等部门查询登记在另一方名下的股权、不动产、车辆等夫妻共同所有的财产状况，有关部门应当", false, "按照有关规定", "予以查询并提供书面查询结果", .rules, false⟩
theorem rule_efb3addc320f_41 (e : Evidence) :
    review check_efb3addc320f_41 e = .met ↔ observed check_efb3addc320f_41 e :=
  met_iff check_efb3addc320f_41 e
example : tests check_efb3addc320f_41 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第二十一条（节选）　水利、住房和城乡建设、自然资源、文化旅游等部门和乡（镇）人民政府应当依照职责，在所属水库、水系，
明示办理依据核对
-/
def check_e731cc5329d4_21 : Rule :=
  ⟨"水利、住房和城乡建设、自然资源、文化旅游等部门和乡（镇）人民政府应当", false, "依照职责", "在所属水库、水系", .division, false⟩
theorem rule_e731cc5329d4_21 (e : Evidence) :
    review check_e731cc5329d4_21 e = .met ↔ observed check_e731cc5329d4_21 e :=
  met_iff check_e731cc5329d4_21 e
example : tests check_e731cc5329d4_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第六十二条（节选）　利用财政性资金设立的科学技术研究开发机构、高等院校可以按照规定自主公开招聘人才，
可选办理依据核对
-/
def check_cbd3cffa2f55_62 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构、高等院校可以", true, "按照规定", "自主公开招聘人才", .rules, false⟩
theorem rule_cbd3cffa2f55_62 (e : Evidence) :
    review check_cbd3cffa2f55_62 e = .met ↔ observed check_cbd3cffa2f55_62 e :=
  met_iff check_cbd3cffa2f55_62 e
example : tests check_cbd3cffa2f55_62 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第二十二条（节选）　国家机关、社会团体、企业事业单位和其他组织应当按照有关规定为本部门、单位人员教育培训提供经费保障。
明示办理依据核对
-/
def check_1b439d67e303_22 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织应当", false, "按照有关规定", "为本部门、单位人员教育培训提供经费保障", .rules, false⟩
theorem rule_1b439d67e303_22 (e : Evidence) :
    review check_1b439d67e303_22 e = .met ↔ observed check_1b439d67e303_22 e :=
  met_iff check_1b439d67e303_22 e
example : tests check_1b439d67e303_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第三十条（节选）　新建居住区应当按照有关规定配套建设养老服务设施，
明示办理依据核对
-/
def check_278e2a2c3dd0_30 : Rule :=
  ⟨"新建居住区应当", false, "按照有关规定", "配套建设养老服务设施", .rules, false⟩
theorem rule_278e2a2c3dd0_30 (e : Evidence) :
    review check_278e2a2c3dd0_30 e = .met ↔ observed check_278e2a2c3dd0_30 e :=
  met_iff check_278e2a2c3dd0_30 e
example : tests check_278e2a2c3dd0_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十二条（节选）　碘盐加工企业、碘盐批发企业和交通不便地区的碘盐零售单位和个人，应当按照规定保持合理的碘盐库存量，
明示办理依据核对
-/
def check_47ccbc2a936c_12 : Rule :=
  ⟨"碘盐加工企业、碘盐批发企业和交通不便地区的碘盐零售单位和个人，应当", false, "按照规定", "保持合理的碘盐库存量", .rules, false⟩
theorem rule_47ccbc2a936c_12 (e : Evidence) :
    review check_47ccbc2a936c_12 e = .met ↔ observed check_47ccbc2a936c_12 e :=
  met_iff check_47ccbc2a936c_12 e
example : tests check_47ccbc2a936c_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
