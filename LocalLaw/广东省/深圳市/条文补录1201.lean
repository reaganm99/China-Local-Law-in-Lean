import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二十一条（节选）　经费的筹集、使用情况应当定期向社会公布。
周期办理
-/
def check_859ead5dff3e_21 : Rule := ⟨.period, "经费的筹集、使用情况", "定期", "向社会公布"⟩
theorem rule_859ead5dff3e_21 (e : Evidence) :
    review check_859ead5dff3e_21 e = .complete ↔ fulfilled check_859ead5dff3e_21 e :=
  complete_iff check_859ead5dff3e_21 e
example : tests check_859ead5dff3e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第三十条（节选）　新闻媒体应当无偿开展义工服务的公益性宣传。
无偿办理
-/
def check_859ead5dff3e_30 : Rule := ⟨.free, "新闻媒体", "无偿", "开展义工服务的公益性宣传"⟩
theorem rule_859ead5dff3e_30 (e : Evidence) :
    review check_859ead5dff3e_30 e = .complete ↔ fulfilled check_859ead5dff3e_30 e :=
  complete_iff check_859ead5dff3e_30 e
example : tests check_859ead5dff3e_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第二十九条（节选）　预算年度终结后，市人民政府财政部门应当及时编制本级决算草案，
及时办理
-/
def check_4900fe93bf39_29 : Rule := ⟨.time, "预算年度终结后，市人民政府财政部门", "及时", "编制本级决算草案"⟩
theorem rule_4900fe93bf39_29 (e : Evidence) :
    review check_4900fe93bf39_29 e = .complete ↔ fulfilled check_4900fe93bf39_29 e :=
  complete_iff check_4900fe93bf39_29 e
example : tests check_4900fe93bf39_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二十八条（节选）　市人大常委会任命的市政府工作部门主要负责人应当每年向市人大常委会报告依法履职情况。
逐年办理
-/
def check_35651e14deb9_28 : Rule := ⟨.period, "市人大常委会任命的市政府工作部门主要负责人", "每年", "向市人大常委会报告依法履职情况"⟩
theorem rule_35651e14deb9_28 (e : Evidence) :
    review check_35651e14deb9_28 e = .complete ↔ fulfilled check_35651e14deb9_28 e :=
  complete_iff check_35651e14deb9_28 e
example : tests check_35651e14deb9_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第三十四条（节选）　提请市人大常委会审议的撤职案，提案人应当书面说明拟撤销职务的理由，
书面方式
-/
def check_35651e14deb9_34 : Rule := ⟨.written, "提请市人大常委会审议的撤职案，提案人", "书面", "说明拟撤销职务的理由"⟩
theorem rule_35651e14deb9_34 (e : Evidence) :
    review check_35651e14deb9_34 e = .complete ↔ fulfilled check_35651e14deb9_34 e :=
  complete_iff check_35651e14deb9_34 e
example : tests check_35651e14deb9_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第十六条（节选）　常务委员会或者督办部门应当定期组织代表对代表议案办理情况进行视察、检查。
周期办理
-/
def check_058c7ceaaf3c_16 : Rule := ⟨.period, "常务委员会或者督办部门", "定期", "组织代表对代表议案办理情况进行视察、检查"⟩
theorem rule_058c7ceaaf3c_16 (e : Evidence) :
    review check_058c7ceaaf3c_16 e = .complete ↔ fulfilled check_058c7ceaaf3c_16 e :=
  complete_iff check_058c7ceaaf3c_16 e
example : tests check_058c7ceaaf3c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第二十九条（节选）　对代表实施逮捕、刑事审判以及其他限制人身自由的措施，必须按照法律规定的程序履行许可或者报告的手续。
依指定依据办理
-/
def check_a6ad4f9b4303_29 : Rule := ⟨.basis, "对代表实施逮捕、刑事审判以及其他限制人身自由的措施，", "按照法律规定的程序", "履行许可或者报告的手续"⟩
theorem rule_a6ad4f9b4303_29 (e : Evidence) :
    review check_a6ad4f9b4303_29 e = .complete ↔ fulfilled check_a6ad4f9b4303_29 e :=
  complete_iff check_a6ad4f9b4303_29 e
example : tests check_a6ad4f9b4303_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第四十四条（节选）　需要终止租赁保障性住房或者停止货币补贴的家庭或者单身居民，应当书面告知市主管部门，
书面方式
-/
def check_7257f4aa1490_44 : Rule := ⟨.written, "需要终止租赁保障性住房或者停止货币补贴的家庭或者单身居民，", "书面", "告知市主管部门"⟩
theorem rule_7257f4aa1490_44 (e : Evidence) :
    review check_7257f4aa1490_44 e = .complete ↔ fulfilled check_7257f4aa1490_44 e :=
  complete_iff check_7257f4aa1490_44 e
example : tests check_7257f4aa1490_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十七条（节选）　特许经营期间，因不可抗力的原因无法继续正常经营的，经营者应当及时报告市政府，
及时办理
-/
def check_0549520b35d8_37 : Rule := ⟨.time, "特许经营期间，因不可抗力的原因无法继续正常经营的，经营者", "及时", "报告市政府"⟩
theorem rule_0549520b35d8_37 (e : Evidence) :
    review check_0549520b35d8_37 e = .complete ↔ fulfilled check_0549520b35d8_37 e :=
  complete_iff check_0549520b35d8_37 e
example : tests check_0549520b35d8_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十八条（节选）　对收容的犬只，七日内能查明养犬人的，应当立即通知养犬人认领；
立即办理
-/
def check_34e6d804f432_28 : Rule := ⟨.time, "对收容的犬只，七日内能查明养犬人的，", "立即", "通知养犬人认领"⟩
theorem rule_34e6d804f432_28 (e : Evidence) :
    review check_34e6d804f432_28 e = .complete ↔ fulfilled check_34e6d804f432_28 e :=
  complete_iff check_34e6d804f432_28 e
example : tests check_34e6d804f432_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第三十八条（节选）　犬只伤人的，养犬人应当立即将伤者送至医疗机构诊治，
立即办理
-/
def check_34e6d804f432_38 : Rule := ⟨.time, "犬只伤人的，养犬人", "立即", "将伤者送至医疗机构诊治"⟩
theorem rule_34e6d804f432_38 (e : Evidence) :
    review check_34e6d804f432_38 e = .complete ↔ fulfilled check_34e6d804f432_38 e :=
  complete_iff check_34e6d804f432_38 e
example : tests check_34e6d804f432_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第十九条（节选）　学校以及周边有敲诈、勒索学生现象或者其他违法行为的，公安机关应当及时处理、整治，
及时办理
-/
def check_63f3a9233628_19 : Rule := ⟨.time, "学校以及周边有敲诈、勒索学生现象或者其他违法行为的，公安机关", "及时", "处理、整治"⟩
theorem rule_63f3a9233628_19 (e : Evidence) :
    review check_63f3a9233628_19 e = .complete ↔ fulfilled check_63f3a9233628_19 e :=
  complete_iff check_63f3a9233628_19 e
example : tests check_63f3a9233628_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第二十七条（节选）　学校区域内应当按照有关规定设置安全警示牌、指示牌和应急照明装置等安全防护措施；
依指定依据办理
-/
def check_63f3a9233628_27 : Rule := ⟨.basis, "学校区域内", "按照有关规定", "设置安全警示牌、指示牌和应急照明装置等安全防护措施"⟩
theorem rule_63f3a9233628_27 (e : Evidence) :
    review check_63f3a9233628_27 e = .complete ↔ fulfilled check_63f3a9233628_27 e :=
  complete_iff check_63f3a9233628_27 e
example : tests check_63f3a9233628_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第五十四条（节选）　学生在教育教学活动中突发疾病或者受到人身伤害的，学校应当及时采取救护措施，
及时办理
-/
def check_63f3a9233628_54 : Rule := ⟨.time, "学生在教育教学活动中突发疾病或者受到人身伤害的，学校", "及时", "采取救护措施"⟩
theorem rule_63f3a9233628_54 (e : Evidence) :
    review check_63f3a9233628_54 e = .complete ↔ fulfilled check_63f3a9233628_54 e :=
  complete_iff check_63f3a9233628_54 e
example : tests check_63f3a9233628_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四十一条（节选）　井盖、沟盖出现破损、移位或者丢失的，产权单位知悉后应当立即设立警示标志，
立即办理
-/
def check_622b7411ad0a_41 : Rule := ⟨.time, "井盖、沟盖出现破损、移位或者丢失的，产权单位知悉后", "立即", "设立警示标志"⟩
theorem rule_622b7411ad0a_41 (e : Evidence) :
    review check_622b7411ad0a_41 e = .complete ↔ fulfilled check_622b7411ad0a_41 e :=
  complete_iff check_622b7411ad0a_41 e
example : tests check_622b7411ad0a_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第五十一条（节选）　发生安全事故，有关单位应当立即启动相应的应急救援预案，
立即办理
-/
def check_622b7411ad0a_51 : Rule := ⟨.time, "发生安全事故，有关单位", "立即", "启动相应的应急救援预案"⟩
theorem rule_622b7411ad0a_51 (e : Evidence) :
    review check_622b7411ad0a_51 e = .complete ↔ fulfilled check_622b7411ad0a_51 e :=
  complete_iff check_622b7411ad0a_51 e
example : tests check_622b7411ad0a_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十二条（节选）　联席会议应当定期召开或者根据需要临时召开。
周期办理
-/
def check_9e380eab44db_22 : Rule := ⟨.period, "联席会议", "定期", "召开或者根据需要临时召开"⟩
theorem rule_9e380eab44db_22 (e : Evidence) :
    review check_9e380eab44db_22 e = .complete ↔ fulfilled check_9e380eab44db_22 e :=
  complete_iff check_9e380eab44db_22 e
example : tests check_9e380eab44db_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十八条（节选）　上级工会应当及时将处理情况向会员和职工予以反馈。
及时办理
-/
def check_9e380eab44db_48 : Rule := ⟨.time, "上级工会", "及时", "将处理情况向会员和职工予以反馈"⟩
theorem rule_9e380eab44db_48 (e : Evidence) :
    review check_9e380eab44db_48 e = .complete ↔ fulfilled check_9e380eab44db_48 e :=
  complete_iff check_9e380eab44db_48 e
example : tests check_9e380eab44db_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第五十条（节选）　市、区审计部门应当按照有关规定对地方总工会工会经费使用情况进行审计监督。
依指定依据办理
-/
def check_9e380eab44db_50 : Rule := ⟨.basis, "市、区审计部门", "按照有关规定", "对地方总工会工会经费使用情况进行审计监督"⟩
theorem rule_9e380eab44db_50 (e : Evidence) :
    review check_9e380eab44db_50 e = .complete ↔ fulfilled check_9e380eab44db_50 e :=
  complete_iff check_9e380eab44db_50 e
example : tests check_9e380eab44db_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第十七条（节选）　执法检查组应当向社会公开执法检查事项和执法检查组联系方式，
社会公开
-/
def check_8fc50242d53c_17 : Rule := ⟨.publicNotice, "执法检查组", "向社会", "公开执法检查事项和执法检查组联系方式"⟩
theorem rule_8fc50242d53c_17 (e : Evidence) :
    review check_8fc50242d53c_17 e = .complete ↔ fulfilled check_8fc50242d53c_17 e :=
  complete_iff check_8fc50242d53c_17 e
example : tests check_8fc50242d53c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第三十四条（节选）　施工单位发生工程质量事故，应当立即报告建设单位、住房建设部门或者有关专业工程主管部门。
立即办理
-/
def check_0fff5969e256_34 : Rule := ⟨.time, "施工单位发生工程质量事故，", "立即", "报告建设单位、住房建设部门或者有关专业工程主管部门"⟩
theorem rule_0fff5969e256_34 (e : Evidence) :
    review check_0fff5969e256_34 e = .complete ↔ fulfilled check_0fff5969e256_34 e :=
  complete_iff check_0fff5969e256_34 e
example : tests check_0fff5969e256_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十条（节选）　律师应当依照法律、法规的规定履行法律援助义务，
依指定依据办理
-/
def check_f5ff2b8418a7_10 : Rule := ⟨.basis, "律师", "依照法律、法规的规定", "履行法律援助义务"⟩
theorem rule_f5ff2b8418a7_10 (e : Evidence) :
    review check_f5ff2b8418a7_10 e = .complete ↔ fulfilled check_f5ff2b8418a7_10 e :=
  complete_iff check_f5ff2b8418a7_10 e
example : tests check_f5ff2b8418a7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第三十九条（节选）　法律援助机构决定提供法律援助的案件，经受援人申请，人民法院或者仲裁机构应当按照有关规定对当事人作出缓交、减交或者免交案件诉讼费、仲裁费的决定。
依指定依据办理
-/
def check_f5ff2b8418a7_39 : Rule := ⟨.basis, "法律援助机构决定提供法律援助的案件，经受援人申请，人民法院或者仲裁机构", "按照有关规定", "对当事人作出缓交、减交或者免交案件诉讼费、仲裁费的决定"⟩
theorem rule_f5ff2b8418a7_39 (e : Evidence) :
    review check_f5ff2b8418a7_39 e = .complete ↔ fulfilled check_f5ff2b8418a7_39 e :=
  complete_iff check_f5ff2b8418a7_39 e
example : tests check_f5ff2b8418a7_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十八条（节选）　不符合条件或者没有胜诉可能和执行可能的，不予受理，应当书面告知申请人，
书面方式
-/
def check_f5ff2b8418a7_48 : Rule := ⟨.written, "不符合条件或者没有胜诉可能和执行可能的，不予受理，", "书面", "告知申请人"⟩
theorem rule_f5ff2b8418a7_48 (e : Evidence) :
    review check_f5ff2b8418a7_48 e = .complete ↔ fulfilled check_f5ff2b8418a7_48 e :=
  complete_iff check_f5ff2b8418a7_48 e
example : tests check_f5ff2b8418a7_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第三十一条（节选）　船舶、设施上负责海上交通安全的人员应当及时对船舶、设施及其与海上交通安全有关的设备进行维护和保养，
及时办理
-/
def check_160e86615b3c_31 : Rule := ⟨.time, "船舶、设施上负责海上交通安全的人员", "及时", "对船舶、设施及其与海上交通安全有关的设备进行维护和保养"⟩
theorem rule_160e86615b3c_31 (e : Evidence) :
    review check_160e86615b3c_31 e = .complete ↔ fulfilled check_160e86615b3c_31 e :=
  complete_iff check_160e86615b3c_31 e
example : tests check_160e86615b3c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第三十六条（节选）　航道、航标维护单位应当根据国家规定对航道、航标进行维护和保养，
依指定依据办理
-/
def check_160e86615b3c_36 : Rule := ⟨.basis, "航道、航标维护单位", "根据国家规定", "对航道、航标进行维护和保养"⟩
theorem rule_160e86615b3c_36 (e : Evidence) :
    review check_160e86615b3c_36 e = .complete ↔ fulfilled check_160e86615b3c_36 e :=
  complete_iff check_160e86615b3c_36 e
example : tests check_160e86615b3c_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第四十五条（节选）　受热带气旋以及其他恶劣天气影响期间，船舶、设施应当及时采取安全防范措施。
及时办理
-/
def check_160e86615b3c_45 : Rule := ⟨.time, "受热带气旋以及其他恶劣天气影响期间，船舶、设施", "及时", "采取安全防范措施"⟩
theorem rule_160e86615b3c_45 (e : Evidence) :
    review check_160e86615b3c_45 e = .complete ↔ fulfilled check_160e86615b3c_45 e :=
  complete_iff check_160e86615b3c_45 e
example : tests check_160e86615b3c_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第五十二条（节选）　参加搜救的单位、船舶和个人应当及时向海救机构、海事部门报告搜救动态和搜救结果。
及时办理
-/
def check_160e86615b3c_52 : Rule := ⟨.time, "参加搜救的单位、船舶和个人", "及时", "向海救机构、海事部门报告搜救动态和搜救结果"⟩
theorem rule_160e86615b3c_52 (e : Evidence) :
    review check_160e86615b3c_52 e = .complete ↔ fulfilled check_160e86615b3c_52 e :=
  complete_iff check_160e86615b3c_52 e
example : tests check_160e86615b3c_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第十九条（节选）　市、区人民政府森林防火指挥部负责组织、协调和监督本行政区域内森林火灾的预防和扑救工作，在接到森林火警或者火灾报告后，应当立即组织力量进行扑救，
立即办理
-/
def check_19e478816fca_19 : Rule := ⟨.time, "市、区人民政府森林防火指挥部负责组织、协调和监督本行政区域内森林火灾的预防和扑救工作，在接到森林火警或者火灾报告后，", "立即", "组织力量进行扑救"⟩
theorem rule_19e478816fca_19 (e : Evidence) :
    review check_19e478816fca_19 e = .complete ↔ fulfilled check_19e478816fca_19 e :=
  complete_iff check_19e478816fca_19 e
example : tests check_19e478816fca_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二十八条（节选）　有害垃圾应当按照相关法律、法规的规定进行收集，
依指定依据办理
-/
def check_c9757f2a337c_28 : Rule := ⟨.basis, "有害垃圾", "按照相关法律、法规的规定", "进行收集"⟩
theorem rule_c9757f2a337c_28 (e : Evidence) :
    review check_c9757f2a337c_28 e = .complete ↔ fulfilled check_c9757f2a337c_28 e :=
  complete_iff check_c9757f2a337c_28 e
example : tests check_c9757f2a337c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第四十七条（节选）　市、区文化广电旅游体育部门应当会同市、区主管部门开展生活垃圾分类宣传教育活动，
会同办理
-/
def check_c9757f2a337c_47 : Rule := ⟨.joint, "市、区文化广电旅游体育部门", "会同市、区主管部门", "开展生活垃圾分类宣传教育活动"⟩
theorem rule_c9757f2a337c_47 (e : Evidence) :
    review check_c9757f2a337c_47 e = .complete ↔ fulfilled check_c9757f2a337c_47 e :=
  complete_iff check_c9757f2a337c_47 e
example : tests check_c9757f2a337c_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第二十三条（节选）　死禽、病禽应当按照国家有关规定进行处理。
依指定依据办理
-/
def check_202d958cc967_23 : Rule := ⟨.basis, "死禽、病禽", "按照国家有关规定", "进行处理"⟩
theorem rule_202d958cc967_23 (e : Evidence) :
    review check_202d958cc967_23 e = .complete ↔ fulfilled check_202d958cc967_23 e :=
  complete_iff check_202d958cc967_23 e
example : tests check_202d958cc967_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第十三条（节选）　职业训练机构取得办学许可证后，应当依照有关规定进行事业单位登记或者民办非企业单位登记，
依指定依据办理
-/
def check_7dfff63d680e_13 : Rule := ⟨.basis, "职业训练机构取得办学许可证后，", "依照有关规定", "进行事业单位登记或者民办非企业单位登记"⟩
theorem rule_7dfff63d680e_13 (e : Evidence) :
    review check_7dfff63d680e_13 e = .complete ↔ fulfilled check_7dfff63d680e_13 e :=
  complete_iff check_7dfff63d680e_13 e
example : tests check_7dfff63d680e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十八条（节选）　按照规定报废的机电设备和机动运输工具，应当及时进行报废和回收、拆解处理，
及时办理
-/
def check_b8df6aa54308_18 : Rule := ⟨.time, "按照规定报废的机电设备和机动运输工具，", "及时", "进行报废和回收、拆解处理"⟩
theorem rule_b8df6aa54308_18 (e : Evidence) :
    review check_b8df6aa54308_18 e = .complete ↔ fulfilled check_b8df6aa54308_18 e :=
  complete_iff check_b8df6aa54308_18 e
example : tests check_b8df6aa54308_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第十条（节选）　农产品生产者应当按照国家规定对其生产的农产品进行质量安全检测，
依指定依据办理
-/
def check_cff8faa8eba1_10 : Rule := ⟨.basis, "农产品生产者", "按照国家规定", "对其生产的农产品进行质量安全检测"⟩
theorem rule_cff8faa8eba1_10 (e : Evidence) :
    review check_cff8faa8eba1_10 e = .complete ↔ fulfilled check_cff8faa8eba1_10 e :=
  complete_iff check_cff8faa8eba1_10 e
example : tests check_cff8faa8eba1_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
