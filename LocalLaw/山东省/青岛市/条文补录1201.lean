import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十二条（节选）　中小企业以应收账款申请担保融资时，其应收账款的付款方，应当及时确认债权债务关系，
及时办理
-/
def check_a7b60cb15b17_32 : Rule := ⟨.time, "中小企业以应收账款申请担保融资时，其应收账款的付款方，", "及时", "确认债权债务关系"⟩
theorem rule_a7b60cb15b17_32 (e : Evidence) :
    review check_a7b60cb15b17_32 e = .complete ↔ fulfilled check_a7b60cb15b17_32 e :=
  complete_iff check_a7b60cb15b17_32 e
example : tests check_a7b60cb15b17_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十四条（节选）　市中小企业发展部门应当会同有关部门建立全市统一的惠企政策发布兑现平台，
会同办理
-/
def check_a7b60cb15b17_44 : Rule := ⟨.joint, "市中小企业发展部门", "会同有关部门", "建立全市统一的惠企政策发布兑现平台"⟩
theorem rule_a7b60cb15b17_44 (e : Evidence) :
    review check_a7b60cb15b17_44 e = .complete ↔ fulfilled check_a7b60cb15b17_44 e :=
  complete_iff check_a7b60cb15b17_44 e
example : tests check_a7b60cb15b17_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第二十五条（节选）　教育行政部门、民办学校举办者对存在重大安全隐患的校舍场地，应当及时委托具有资质的鉴定机构进行房屋安全鉴定，
及时办理
-/
def check_ac34d7313b31_25 : Rule := ⟨.time, "教育行政部门、民办学校举办者对存在重大安全隐患的校舍场地，", "及时", "委托具有资质的鉴定机构进行房屋安全鉴定"⟩
theorem rule_ac34d7313b31_25 (e : Evidence) :
    review check_ac34d7313b31_25 e = .complete ↔ fulfilled check_ac34d7313b31_25 e :=
  complete_iff check_ac34d7313b31_25 e
example : tests check_ac34d7313b31_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第二十九条（节选）　承办单位应当及时将答复意见书录入代表建议管理系统。
及时办理
-/
def check_7c242b95790f_29 : Rule := ⟨.time, "承办单位", "及时", "将答复意见书录入代表建议管理系统"⟩
theorem rule_7c242b95790f_29 (e : Evidence) :
    review check_7c242b95790f_29 e = .complete ↔ fulfilled check_7c242b95790f_29 e :=
  complete_iff check_7c242b95790f_29 e
example : tests check_7c242b95790f_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三十二条（节选）　市人民代表大会常务委员会组成人员联系代表过程中代表提出的意见建议，应当及时转交市人民代表大会常务委员会代表工作机构，
及时办理
-/
def check_7c242b95790f_32 : Rule := ⟨.time, "市人民代表大会常务委员会组成人员联系代表过程中代表提出的意见建议，", "及时", "转交市人民代表大会常务委员会代表工作机构"⟩
theorem rule_7c242b95790f_32 (e : Evidence) :
    review check_7c242b95790f_32 e = .complete ↔ fulfilled check_7c242b95790f_32 e :=
  complete_iff check_7c242b95790f_32 e
example : tests check_7c242b95790f_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三十七条（节选）　市人民代表大会常务委员会主任会议应当定期听取代表建议、批评和意见的办理、督办情况报告。
周期办理
-/
def check_7c242b95790f_37 : Rule := ⟨.period, "市人民代表大会常务委员会主任会议", "定期", "听取代表建议、批评和意见的办理、督办情况报告"⟩
theorem rule_7c242b95790f_37 (e : Evidence) :
    review check_7c242b95790f_37 e = .complete ↔ fulfilled check_7c242b95790f_37 e :=
  complete_iff check_7c242b95790f_37 e
example : tests check_7c242b95790f_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第九条（节选）　价格主管部门应当向社会公开听证方案、定价成本监审结论、听证会参加人名单和对听证会参加人主要意见的采纳情况以及理由。
社会公开
-/
def check_236e3f1c5b66_9 : Rule := ⟨.publicNotice, "价格主管部门", "向社会", "公开听证方案、定价成本监审结论、听证会参加人名单和对听证会参加人主要意见的采纳情况以及理由"⟩
theorem rule_236e3f1c5b66_9 (e : Evidence) :
    review check_236e3f1c5b66_9 e = .complete ↔ fulfilled check_236e3f1c5b66_9 e :=
  complete_iff check_236e3f1c5b66_9 e
example : tests check_236e3f1c5b66_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第二十三条（节选）　价格主管部门应当及时对应急监测信息进行审查、核实、综合分析，
及时办理
-/
def check_daec50664faf_23 : Rule := ⟨.time, "价格主管部门", "及时", "对应急监测信息进行审查、核实、综合分析"⟩
theorem rule_daec50664faf_23 (e : Evidence) :
    review check_daec50664faf_23 e = .complete ↔ fulfilled check_daec50664faf_23 e :=
  complete_iff check_daec50664faf_23 e
example : tests check_daec50664faf_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十六条（节选）　发展改革部门应当会同卫生健康部门制定非营利性医院停车服务收费标准，
会同办理
-/
def check_709e18a77cb9_36 : Rule := ⟨.joint, "发展改革部门", "会同卫生健康部门", "制定非营利性医院停车服务收费标准"⟩
theorem rule_709e18a77cb9_36 (e : Evidence) :
    review check_709e18a77cb9_36 e = .complete ↔ fulfilled check_709e18a77cb9_36 e :=
  complete_iff check_709e18a77cb9_36 e
example : tests check_709e18a77cb9_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第二十四条（节选）　市、区（市）人民政府应当每年组织本行政区域的全民健身运动会、社区运动会。
逐年办理
-/
def check_ee8c890a4a03_24 : Rule := ⟨.period, "市、区（市）人民政府", "每年", "组织本行政区域的全民健身运动会、社区运动会"⟩
theorem rule_ee8c890a4a03_24 (e : Evidence) :
    review check_ee8c890a4a03_24 e = .complete ↔ fulfilled check_ee8c890a4a03_24 e :=
  complete_iff check_ee8c890a4a03_24 e
example : tests check_ee8c890a4a03_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第十九条（节选）　因交通事故造成公路路产损害的,公安机关应当及时通知公路管理机构进行处理。
及时办理
-/
def check_f40cfcc2e551_19 : Rule := ⟨.time, "因交通事故造成公路路产损害的,公安机关", "及时", "通知公路管理机构进行处理"⟩
theorem rule_f40cfcc2e551_19 (e : Evidence) :
    review check_f40cfcc2e551_19 e = .complete ↔ fulfilled check_f40cfcc2e551_19 e :=
  complete_iff check_f40cfcc2e551_19 e
example : tests check_f40cfcc2e551_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二十条（节选）　造成公路损坏的,责任者应当及时报告公路管理机构,并接受公路管理机构的现场调查处理。
及时办理
-/
def check_f40cfcc2e551_20 : Rule := ⟨.time, "造成公路损坏的,责任者", "及时", "报告公路管理机构,并接受公路管理机构的现场调查处理"⟩
theorem rule_f40cfcc2e551_20 (e : Evidence) :
    review check_f40cfcc2e551_20 e = .complete ↔ fulfilled check_f40cfcc2e551_20 e :=
  complete_iff check_f40cfcc2e551_20 e
example : tests check_f40cfcc2e551_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第十一条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_6c7afb5ef876_11 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_6c7afb5ef876_11 (e : Evidence) :
    review check_6c7afb5ef876_11 e = .complete ↔ fulfilled check_6c7afb5ef876_11 e :=
  complete_iff check_6c7afb5ef876_11 e
example : tests check_6c7afb5ef876_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第十三条（节选）　对疑似患有狂犬病的犬只，养犬人应当立即采取隔离等控制措施，
立即办理
-/
def check_6c7afb5ef876_13 : Rule := ⟨.time, "对疑似患有狂犬病的犬只，养犬人", "立即", "采取隔离等控制措施"⟩
theorem rule_6c7afb5ef876_13 (e : Evidence) :
    review check_6c7afb5ef876_13 e = .complete ↔ fulfilled check_6c7afb5ef876_13 e :=
  complete_iff check_6c7afb5ef876_13 e
example : tests check_6c7afb5ef876_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第二十一条（节选）　用人单位进行自查后，应当如实提供有关材料，
如实提供
-/
def check_fd76a97fb452_21 : Rule := ⟨.truthful, "用人单位进行自查后，", "如实", "提供有关材料"⟩
theorem rule_fd76a97fb452_21 (e : Evidence) :
    review check_fd76a97fb452_21 e = .complete ↔ fulfilled check_fd76a97fb452_21 e :=
  complete_iff check_fd76a97fb452_21 e
example : tests check_fd76a97fb452_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第三十四条（节选）　因历史建筑、传统风貌建筑保护需要，对房屋实施征收、置换的，应当依照有关法律、法规规定予以补偿。
依指定依据办理
-/
def check_be1e75f810e4_34 : Rule := ⟨.basis, "因历史建筑、传统风貌建筑保护需要，对房屋实施征收、置换的，", "依照有关法律、法规规定", "予以补偿"⟩
theorem rule_be1e75f810e4_34 (e : Evidence) :
    review check_be1e75f810e4_34 e = .complete ↔ fulfilled check_be1e75f810e4_34 e :=
  complete_iff check_be1e75f810e4_34 e
example : tests check_be1e75f810e4_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十条（节选）　金融管理部门应当会同有关部门加强电子支付、商业预付卡等新型支付方式研究，
会同办理
-/
def check_6334d38d8d0a_20 : Rule := ⟨.joint, "金融管理部门", "会同有关部门", "加强电子支付、商业预付卡等新型支付方式研究"⟩
theorem rule_6334d38d8d0a_20 (e : Evidence) :
    review check_6334d38d8d0a_20 e = .complete ↔ fulfilled check_6334d38d8d0a_20 e :=
  complete_iff check_6334d38d8d0a_20 e
example : tests check_6334d38d8d0a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第四十九条（节选）　接到投诉举报的有关人民政府和有关部门对投诉举报应当及时核实、处理。
及时办理
-/
def check_a5073362bb07_49 : Rule := ⟨.time, "接到投诉举报的有关人民政府和有关部门对投诉举报", "及时", "核实、处理"⟩
theorem rule_a5073362bb07_49 (e : Evidence) :
    review check_a5073362bb07_49 e = .complete ↔ fulfilled check_a5073362bb07_49 e :=
  complete_iff check_a5073362bb07_49 e
example : tests check_a5073362bb07_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第三十九条（节选）　供水企业对其管理维护的供水设施应当定期检查,发现问题及时维修。
周期办理
-/
def check_4b925ffb6665_39 : Rule := ⟨.period, "供水企业对其管理维护的供水设施", "定期", "检查,发现问题及时维修"⟩
theorem rule_4b925ffb6665_39 (e : Evidence) :
    review check_4b925ffb6665_39 e = .complete ↔ fulfilled check_4b925ffb6665_39 e :=
  complete_iff check_4b925ffb6665_39 e
example : tests check_4b925ffb6665_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第二十六条（节选）　客运经营者应当定期对客运车辆进行维护和检测,消除客运安全事故隐患。
周期办理
-/
def check_aad1d9883f2f_26 : Rule := ⟨.period, "客运经营者", "定期", "对客运车辆进行维护和检测,消除客运安全事故隐患"⟩
theorem rule_aad1d9883f2f_26 (e : Evidence) :
    review check_aad1d9883f2f_26 e = .complete ↔ fulfilled check_aad1d9883f2f_26 e :=
  complete_iff check_aad1d9883f2f_26 e
example : tests check_aad1d9883f2f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十一条（节选）　经房管机关鉴定有倒塌危险的房屋，房产出租单位必须及时采取措施，
及时办理
-/
def check_4b8f453a6c21_31 : Rule := ⟨.time, "经房管机关鉴定有倒塌危险的房屋，房产出租单位", "及时", "采取措施"⟩
theorem rule_4b8f453a6c21_31 (e : Evidence) :
    review check_4b8f453a6c21_31 e = .complete ↔ fulfilled check_4b8f453a6c21_31 e :=
  complete_iff check_4b8f453a6c21_31 e
example : tests check_4b8f453a6c21_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第十八条（节选）　当事人或者有关人员接受询问应当如实提供姓名或者名称、住址、联络方式等信息。
如实提供
-/
def check_606dcbaa7d03_18 : Rule := ⟨.truthful, "当事人或者有关人员接受询问", "如实", "提供姓名或者名称、住址、联络方式等信息"⟩
theorem rule_606dcbaa7d03_18 (e : Evidence) :
    review check_606dcbaa7d03_18 e = .complete ↔ fulfilled check_606dcbaa7d03_18 e :=
  complete_iff check_606dcbaa7d03_18 e
example : tests check_606dcbaa7d03_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第五条（节选）　单位和个人应当按照有关规定履行植树和其他绿化义务。
依指定依据办理
-/
def check_12abdb80a507_5 : Rule := ⟨.basis, "单位和个人", "按照有关规定", "履行植树和其他绿化义务"⟩
theorem rule_12abdb80a507_5 (e : Evidence) :
    review check_12abdb80a507_5 e = .complete ↔ fulfilled check_12abdb80a507_5 e :=
  complete_iff check_12abdb80a507_5 e
example : tests check_12abdb80a507_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第八条（节选）　市、县级市城市园林绿化行政主管部门应当会同城乡规划主管部门编制城市绿地系统规划，
会同办理
-/
def check_12abdb80a507_8 : Rule := ⟨.joint, "市、县级市城市园林绿化行政主管部门", "会同城乡规划主管部门", "编制城市绿地系统规划"⟩
theorem rule_12abdb80a507_8 (e : Evidence) :
    review check_12abdb80a507_8 e = .complete ↔ fulfilled check_12abdb80a507_8 e :=
  complete_iff check_12abdb80a507_8 e
example : tests check_12abdb80a507_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第四十一条（节选）　城管执法部门在实施城市绿化监督检查时，对绿地面积以及涉及城市绿化专业内容的事项不能直接确认的，应当书面征询城市园林绿化行政主管部门意见，
书面方式
-/
def check_12abdb80a507_41 : Rule := ⟨.written, "城管执法部门在实施城市绿化监督检查时，对绿地面积以及涉及城市绿化专业内容的事项不能直接确认的，", "书面", "征询城市园林绿化行政主管部门意见"⟩
theorem rule_12abdb80a507_41 (e : Evidence) :
    review check_12abdb80a507_41 e = .complete ↔ fulfilled check_12abdb80a507_41 e :=
  complete_iff check_12abdb80a507_41 e
example : tests check_12abdb80a507_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第二十四条（节选）　凡具备中水和其他再生水利用条件的单位,应当按照有关规定建设实施中水和其他再生水利用工程。
依指定依据办理
-/
def check_4d2331ec7b76_24 : Rule := ⟨.basis, "凡具备中水和其他再生水利用条件的单位,", "按照有关规定", "建设实施中水和其他再生水利用工程"⟩
theorem rule_4d2331ec7b76_24 (e : Evidence) :
    review check_4d2331ec7b76_24 e = .complete ↔ fulfilled check_4d2331ec7b76_24 e :=
  complete_iff check_4d2331ec7b76_24 e
example : tests check_4d2331ec7b76_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第五条（节选）　市、区（市）人民政府应当定期组织有关部门和专家对城市风貌保护状况和规划实施情况进行评估，
周期办理
-/
def check_f8e0212388ad_5 : Rule := ⟨.period, "市、区（市）人民政府", "定期", "组织有关部门和专家对城市风貌保护状况和规划实施情况进行评估"⟩
theorem rule_f8e0212388ad_5 (e : Evidence) :
    review check_f8e0212388ad_5 e = .complete ↔ fulfilled check_f8e0212388ad_5 e :=
  complete_iff check_f8e0212388ad_5 e
example : tests check_f8e0212388ad_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第三十一条（节选）　发现排水管道堵塞、污水冒溢、排水设施损坏或者丢失等情况时，应当及时组织抢修，
及时办理
-/
def check_4b3429cc2146_31 : Rule := ⟨.time, "发现排水管道堵塞、污水冒溢、排水设施损坏或者丢失等情况时，", "及时", "组织抢修"⟩
theorem rule_4b3429cc2146_31 (e : Evidence) :
    review check_4b3429cc2146_31 e = .complete ↔ fulfilled check_4b3429cc2146_31 e :=
  complete_iff check_4b3429cc2146_31 e
example : tests check_4b3429cc2146_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第十八条（节选）　幼儿园应当按照国家、省、市有关规定配备工作人员。
依指定依据办理
-/
def check_a2ace94286c2_18 : Rule := ⟨.basis, "幼儿园", "按照国家、省、市有关规定", "配备工作人员"⟩
theorem rule_a2ace94286c2_18 (e : Evidence) :
    review check_a2ace94286c2_18 e = .complete ↔ fulfilled check_a2ace94286c2_18 e :=
  complete_iff check_a2ace94286c2_18 e
example : tests check_a2ace94286c2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第四十七条（节选）　教育行政部门应当会同有关部门建立幼儿园质量评估监管体系，
会同办理
-/
def check_a2ace94286c2_47 : Rule := ⟨.joint, "教育行政部门", "会同有关部门", "建立幼儿园质量评估监管体系"⟩
theorem rule_a2ace94286c2_47 (e : Evidence) :
    review check_a2ace94286c2_47 e = .complete ↔ fulfilled check_a2ace94286c2_47 e :=
  complete_iff check_a2ace94286c2_47 e
example : tests check_a2ace94286c2_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第十九条（节选）　安全生产委员会每季度至少召开一次会议，会议情况应当如实记录存档。
如实提供
-/
def check_95956739203e_19 : Rule := ⟨.truthful, "安全生产委员会每季度至少召开一次会议，会议情况", "如实", "记录存档"⟩
theorem rule_95956739203e_19 (e : Evidence) :
    review check_95956739203e_19 e = .complete ↔ fulfilled check_95956739203e_19 e :=
  complete_iff check_95956739203e_19 e
example : tests check_95956739203e_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第二十九条（节选）　治理方案、治理结果等情况应当及时向负有安全生产监督管理职责的部门和职工大会或者职工代表大会报告。
及时办理
-/
def check_95956739203e_29 : Rule := ⟨.time, "治理方案、治理结果等情况", "及时", "向负有安全生产监督管理职责的部门和职工大会或者职工代表大会报告"⟩
theorem rule_95956739203e_29 (e : Evidence) :
    review check_95956739203e_29 e = .complete ↔ fulfilled check_95956739203e_29 e :=
  complete_iff check_95956739203e_29 e
example : tests check_95956739203e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第五十四条（节选）　应急管理部门应当会同有关部门建立生产安全事故应急救援信息系统，
会同办理
-/
def check_95956739203e_54 : Rule := ⟨.joint, "应急管理部门", "会同有关部门", "建立生产安全事故应急救援信息系统"⟩
theorem rule_95956739203e_54 (e : Evidence) :
    review check_95956739203e_54 e = .complete ↔ fulfilled check_95956739203e_54 e :=
  complete_iff check_95956739203e_54 e
example : tests check_95956739203e_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第十四条（节选）　体育彩票公益金应当按照国家有关规定对开展妇女体育活动给予支持。
依指定依据办理
-/
def check_aecad8dee743_14 : Rule := ⟨.basis, "体育彩票公益金", "按照国家有关规定", "对开展妇女体育活动给予支持"⟩
theorem rule_aecad8dee743_14 (e : Evidence) :
    review check_aecad8dee743_14 e = .complete ↔ fulfilled check_aecad8dee743_14 e :=
  complete_iff check_aecad8dee743_14 e
example : tests check_aecad8dee743_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第九条（节选）　报刊、广播、电视、网络等新闻媒体，应当定期开展献血的公益性宣传。
周期办理
-/
def check_64e46ae96f62_9 : Rule := ⟨.period, "报刊、广播、电视、网络等新闻媒体，", "定期", "开展献血的公益性宣传"⟩
theorem rule_64e46ae96f62_9 (e : Evidence) :
    review check_64e46ae96f62_9 e = .complete ↔ fulfilled check_64e46ae96f62_9 e :=
  complete_iff check_64e46ae96f62_9 e
example : tests check_64e46ae96f62_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第九条（节选）　市、区（市）人民政府应当每年向本级人民代表大会常务委员会提出审计机关对预算执行情况和其他财政收支情况的审计工作报告。
逐年办理
-/
def check_f4da8b1917eb_9 : Rule := ⟨.period, "市、区（市）人民政府", "每年", "向本级人民代表大会常务委员会提出审计机关对预算执行情况和其他财政收支情况的审计工作报告"⟩
theorem rule_f4da8b1917eb_9 (e : Evidence) :
    review check_f4da8b1917eb_9 e = .complete ↔ fulfilled check_f4da8b1917eb_9 e :=
  complete_iff check_f4da8b1917eb_9 e
example : tests check_f4da8b1917eb_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三十一条（节选）　依法属于审计机关审计监督对象的单位，应当按照国家有关规定建立健全内部审计制度，
依指定依据办理
-/
def check_f4da8b1917eb_31 : Rule := ⟨.basis, "依法属于审计机关审计监督对象的单位，", "按照国家有关规定", "建立健全内部审计制度"⟩
theorem rule_f4da8b1917eb_31 (e : Evidence) :
    review check_f4da8b1917eb_31 e = .complete ↔ fulfilled check_f4da8b1917eb_31 e :=
  complete_iff check_f4da8b1917eb_31 e
example : tests check_f4da8b1917eb_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第三十条（节选）　活动结束后应当及时清理临时性设施和物料临时堆场，
及时办理
-/
def check_2825c2053589_30 : Rule := ⟨.time, "活动结束后", "及时", "清理临时性设施和物料临时堆场"⟩
theorem rule_2825c2053589_30 (e : Evidence) :
    review check_2825c2053589_30 e = .complete ↔ fulfilled check_2825c2053589_30 e :=
  complete_iff check_2825c2053589_30 e
example : tests check_2825c2053589_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第五条（节选）　市、区（市）房屋行政主管部门应当会同有关部门开展房屋使用安全知识宣传，
会同办理
-/
def check_967f3f687f43_5 : Rule := ⟨.joint, "市、区（市）房屋行政主管部门", "会同有关部门", "开展房屋使用安全知识宣传"⟩
theorem rule_967f3f687f43_5 (e : Evidence) :
    review check_967f3f687f43_5 e = .complete ↔ fulfilled check_967f3f687f43_5 e :=
  complete_iff check_967f3f687f43_5 e
example : tests check_967f3f687f43_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第七条（节选）　房屋使用人对房屋使用中发现的安全问题，应当及时通知房屋使用安全责任人，
及时办理
-/
def check_967f3f687f43_7 : Rule := ⟨.time, "房屋使用人对房屋使用中发现的安全问题，", "及时", "通知房屋使用安全责任人"⟩
theorem rule_967f3f687f43_7 (e : Evidence) :
    review check_967f3f687f43_7 e = .complete ↔ fulfilled check_967f3f687f43_7 e :=
  complete_iff check_967f3f687f43_7 e
example : tests check_967f3f687f43_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第二十九条（节选）　对超过设计使用年限且已经鉴定为危险房屋的居民住宅，区（市）房屋行政主管部门或者镇人民政府、街道办事处应当及时向区（市）人民政府报告，
及时办理
-/
def check_967f3f687f43_29 : Rule := ⟨.time, "对超过设计使用年限且已经鉴定为危险房屋的居民住宅，区（市）房屋行政主管部门或者镇人民政府、街道办事处", "及时", "向区（市）人民政府报告"⟩
theorem rule_967f3f687f43_29 (e : Evidence) :
    review check_967f3f687f43_29 e = .complete ↔ fulfilled check_967f3f687f43_29 e :=
  complete_iff check_967f3f687f43_29 e
example : tests check_967f3f687f43_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第三十八条（节选）　教育、卫生、文化、体育、交通、民政、商务等部门应当定期对本行业人员密集场所的房屋组织开展安全检查，
周期办理
-/
def check_967f3f687f43_38 : Rule := ⟨.period, "教育、卫生、文化、体育、交通、民政、商务等部门", "定期", "对本行业人员密集场所的房屋组织开展安全检查"⟩
theorem rule_967f3f687f43_38 (e : Evidence) :
    review check_967f3f687f43_38 e = .complete ↔ fulfilled check_967f3f687f43_38 e :=
  complete_iff check_967f3f687f43_38 e
example : tests check_967f3f687f43_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十五条（节选）　区（市）人民政府应当立即协调有关部门，
立即办理
-/
def check_bf7935d78eee_35 : Rule := ⟨.time, "区（市）人民政府", "立即", "协调有关部门"⟩
theorem rule_bf7935d78eee_35 (e : Evidence) :
    review check_bf7935d78eee_35 e = .complete ↔ fulfilled check_bf7935d78eee_35 e :=
  complete_iff check_bf7935d78eee_35 e
example : tests check_bf7935d78eee_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第三十二条（节选）　培训经营者、从业资格培训经营者、教练场经营者应当按照有关规定向道路运输管理机构报送统计资料。
依指定依据办理
-/
def check_9b9ed1827e16_32 : Rule := ⟨.basis, "培训经营者、从业资格培训经营者、教练场经营者", "按照有关规定", "向道路运输管理机构报送统计资料"⟩
theorem rule_9b9ed1827e16_32 (e : Evidence) :
    review check_9b9ed1827e16_32 e = .complete ↔ fulfilled check_9b9ed1827e16_32 e :=
  complete_iff check_9b9ed1827e16_32 e
example : tests check_9b9ed1827e16_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第三十三条（节选）　从业资格培训经营者应当按照本章的有关规定开展经营活动。
依指定依据办理
-/
def check_9b9ed1827e16_33 : Rule := ⟨.basis, "从业资格培训经营者", "按照本章的有关规定", "开展经营活动"⟩
theorem rule_9b9ed1827e16_33 (e : Evidence) :
    review check_9b9ed1827e16_33 e = .complete ↔ fulfilled check_9b9ed1827e16_33 e :=
  complete_iff check_9b9ed1827e16_33 e
example : tests check_9b9ed1827e16_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十五条（节选）　森林防火指挥机构接到森林火灾报告后，应当立即派员赶赴现场，
立即办理
-/
def check_2dab0be2905e_25 : Rule := ⟨.time, "森林防火指挥机构接到森林火灾报告后，", "立即", "派员赶赴现场"⟩
theorem rule_2dab0be2905e_25 (e : Evidence) :
    review check_2dab0be2905e_25 e = .complete ↔ fulfilled check_2dab0be2905e_25 e :=
  complete_iff check_2dab0be2905e_25 e
example : tests check_2dab0be2905e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二十二条（节选）　学校应当定期组织专业人员对特殊教育教师进行心理辅导。
周期办理
-/
def check_99d386e0fb91_22 : Rule := ⟨.period, "学校", "定期", "组织专业人员对特殊教育教师进行心理辅导"⟩
theorem rule_99d386e0fb91_22 (e : Evidence) :
    review check_99d386e0fb91_22 e = .complete ↔ fulfilled check_99d386e0fb91_22 e :=
  complete_iff check_99d386e0fb91_22 e
example : tests check_99d386e0fb91_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十一条（节选）　市、区（市）人民政府应当每年安排一定数额的残疾人就业保障金用于特殊教育学校开展职业技能和实用技术培训。
逐年办理
-/
def check_99d386e0fb91_31 : Rule := ⟨.period, "市、区（市）人民政府", "每年", "安排一定数额的残疾人就业保障金用于特殊教育学校开展职业技能和实用技术培训"⟩
theorem rule_99d386e0fb91_31 (e : Evidence) :
    review check_99d386e0fb91_31 e = .complete ↔ fulfilled check_99d386e0fb91_31 e :=
  complete_iff check_99d386e0fb91_31 e
example : tests check_99d386e0fb91_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十三条（节选）　市、区（市）人民政府有关部门和残疾人联合会应当定期举办残疾人文化艺术活动和体育活动，
周期办理
-/
def check_99d386e0fb91_33 : Rule := ⟨.period, "市、区（市）人民政府有关部门和残疾人联合会", "定期", "举办残疾人文化艺术活动和体育活动"⟩
theorem rule_99d386e0fb91_33 (e : Evidence) :
    review check_99d386e0fb91_33 e = .complete ↔ fulfilled check_99d386e0fb91_33 e :=
  complete_iff check_99d386e0fb91_33 e
example : tests check_99d386e0fb91_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十五条（节选）　本市的广播、电视、报刊、网站等新闻媒介，应当免费刊播保障残疾人合法权益的公益广告、开办专题栏目，
免费办理
-/
def check_99d386e0fb91_35 : Rule := ⟨.free, "本市的广播、电视、报刊、网站等新闻媒介，", "免费", "刊播保障残疾人合法权益的公益广告、开办专题栏目"⟩
theorem rule_99d386e0fb91_35 (e : Evidence) :
    review check_99d386e0fb91_35 e = .complete ↔ fulfilled check_99d386e0fb91_35 e :=
  complete_iff check_99d386e0fb91_35 e
example : tests check_99d386e0fb91_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第六条（节选）　建设主管部门应当会同发展和改革等有关部门编制本行政区域民用建筑节能规划和年度计划。
会同办理
-/
def check_f571ba7bf12b_6 : Rule := ⟨.joint, "建设主管部门", "会同发展和改革等有关部门", "编制本行政区域民用建筑节能规划和年度计划"⟩
theorem rule_f571ba7bf12b_6 (e : Evidence) :
    review check_f571ba7bf12b_6 e = .complete ↔ fulfilled check_f571ba7bf12b_6 e :=
  complete_iff check_f571ba7bf12b_6 e
example : tests check_f571ba7bf12b_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第三十八条（节选）　市人民政府应当定期组织有关部门对区（市）人民政府民用建筑节能专项资金的管理使用情况、既有民用建筑节能改造年度计划完成情况、集中供热分户计量推行情况、可再生能源在民用建筑中的应用情况等进行监督检查。
周期办理
-/
def check_f571ba7bf12b_38 : Rule := ⟨.period, "市人民政府", "定期", "组织有关部门对区（市）人民政府民用建筑节能专项资金的管理使用情况、既有民用建筑节能改造年度计划完成情况、集中供热分户计量推行情况、可再生能源在民用建筑中的应用情况等进行监督检查"⟩
theorem rule_f571ba7bf12b_38 (e : Evidence) :
    review check_f571ba7bf12b_38 e = .complete ↔ fulfilled check_f571ba7bf12b_38 e :=
  complete_iff check_f571ba7bf12b_38 e
example : tests check_f571ba7bf12b_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第十六条（节选）　气象主管机构应当会同有关部门加强对雷电防护装置检测工作的指导和监督。
会同办理
-/
def check_b8060134f688_16 : Rule := ⟨.joint, "气象主管机构", "会同有关部门", "加强对雷电防护装置检测工作的指导和监督"⟩
theorem rule_b8060134f688_16 (e : Evidence) :
    review check_b8060134f688_16 e = .complete ↔ fulfilled check_b8060134f688_16 e :=
  complete_iff check_b8060134f688_16 e
example : tests check_b8060134f688_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二十八条（节选）　电信运营商还应当及时安排优先通道，
及时办理
-/
def check_b8060134f688_28 : Rule := ⟨.time, "电信运营商还", "及时", "安排优先通道"⟩
theorem rule_b8060134f688_28 (e : Evidence) :
    review check_b8060134f688_28 e = .complete ↔ fulfilled check_b8060134f688_28 e :=
  complete_iff check_b8060134f688_28 e
example : tests check_b8060134f688_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二十九条（节选）　气象主管机构所属气象台站应当及时向本级人民政府、有关部门报告气象灾害预警信息以及预警原因、可能影响的范围和程度等情况。
及时办理
-/
def check_b8060134f688_29 : Rule := ⟨.time, "气象主管机构所属气象台站", "及时", "向本级人民政府、有关部门报告气象灾害预警信息以及预警原因、可能影响的范围和程度等情况"⟩
theorem rule_b8060134f688_29 (e : Evidence) :
    review check_b8060134f688_29 e = .complete ↔ fulfilled check_b8060134f688_29 e :=
  complete_iff check_b8060134f688_29 e
example : tests check_b8060134f688_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十三条（节选）　对河道堤防、闸坝、泵站等水工程，河道主管机关应当定期组织安全检查、安全鉴定，
周期办理
-/
def check_a4849ce809c9_13 : Rule := ⟨.period, "对河道堤防、闸坝、泵站等水工程，河道主管机关", "定期", "组织安全检查、安全鉴定"⟩
theorem rule_a4849ce809c9_13 (e : Evidence) :
    review check_a4849ce809c9_13 e = .complete ↔ fulfilled check_a4849ce809c9_13 e :=
  complete_iff check_a4849ce809c9_13 e
example : tests check_a4849ce809c9_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十一条（节选）　发现重点污染物排放总量超过控制指标的，或者水功能区的水质未达到水域使用功能对水质的要求的，应当及时报告有关人民政府采取治理措施，
及时办理
-/
def check_a4849ce809c9_31 : Rule := ⟨.time, "发现重点污染物排放总量超过控制指标的，或者水功能区的水质未达到水域使用功能对水质的要求的，", "及时", "报告有关人民政府采取治理措施"⟩
theorem rule_a4849ce809c9_31 (e : Evidence) :
    review check_a4849ce809c9_31 e = .complete ↔ fulfilled check_a4849ce809c9_31 e :=
  complete_iff check_a4849ce809c9_31 e
example : tests check_a4849ce809c9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第三十条（节选）　公安机关交通管理部门、交通运输主管部门应当会同有关部门加强浮山和太平山公园周边交通综合治理，
会同办理
-/
def check_a10912f5ae98_30 : Rule := ⟨.joint, "公安机关交通管理部门、交通运输主管部门", "会同有关部门", "加强浮山和太平山公园周边交通综合治理"⟩
theorem rule_a10912f5ae98_30 (e : Evidence) :
    review check_a10912f5ae98_30 e = .complete ↔ fulfilled check_a10912f5ae98_30 e :=
  complete_iff check_a10912f5ae98_30 e
example : tests check_a10912f5ae98_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第四十条（节选）　园林和林业主管部门应当会同公安、综合执法等部门建立执法协调联络机制，
会同办理
-/
def check_a10912f5ae98_40 : Rule := ⟨.joint, "园林和林业主管部门", "会同公安、综合执法等部门", "建立执法协调联络机制"⟩
theorem rule_a10912f5ae98_40 (e : Evidence) :
    review check_a10912f5ae98_40 e = .complete ↔ fulfilled check_a10912f5ae98_40 e :=
  complete_iff check_a10912f5ae98_40 e
example : tests check_a10912f5ae98_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第四十一条（节选）　有关主管部门应当及时受理投诉举报并依法处理。
及时办理
-/
def check_a10912f5ae98_41 : Rule := ⟨.time, "有关主管部门", "及时", "受理投诉举报并依法处理"⟩
theorem rule_a10912f5ae98_41 (e : Evidence) :
    review check_a10912f5ae98_41 e = .complete ↔ fulfilled check_a10912f5ae98_41 e :=
  complete_iff check_a10912f5ae98_41 e
example : tests check_a10912f5ae98_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二十二条（节选）　制造、更新改造、进口、购置渔船应当按照国家和省有关规定办理手续。
依指定依据办理
-/
def check_0072a0012f50_22 : Rule := ⟨.basis, "制造、更新改造、进口、购置渔船", "按照国家和省有关规定", "办理手续"⟩
theorem rule_0072a0012f50_22 (e : Evidence) :
    review check_0072a0012f50_22 e = .complete ↔ fulfilled check_0072a0012f50_22 e :=
  complete_iff check_0072a0012f50_22 e
example : tests check_0072a0012f50_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十六条（节选）　渔业无线电管理机构应当定期对渔业无线电设备的常规技术指标进行核验、检测。
周期办理
-/
def check_0072a0012f50_36 : Rule := ⟨.period, "渔业无线电管理机构", "定期", "对渔业无线电设备的常规技术指标进行核验、检测"⟩
theorem rule_0072a0012f50_36 (e : Evidence) :
    review check_0072a0012f50_36 e = .complete ↔ fulfilled check_0072a0012f50_36 e :=
  complete_iff check_0072a0012f50_36 e
example : tests check_0072a0012f50_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第二十四条（节选）　依法使用海域或者海岸的单位和个人，应当及时清除其用海范围内的生活垃圾和其他废弃物。
及时办理
-/
def check_aaa49c3aa5b6_24 : Rule := ⟨.time, "依法使用海域或者海岸的单位和个人，", "及时", "清除其用海范围内的生活垃圾和其他废弃物"⟩
theorem rule_aaa49c3aa5b6_24 (e : Evidence) :
    review check_aaa49c3aa5b6_24 e = .complete ↔ fulfilled check_aaa49c3aa5b6_24 e :=
  complete_iff check_aaa49c3aa5b6_24 e
example : tests check_aaa49c3aa5b6_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三十四条（节选）　生态环境主管部门应当会同有关部门对可能发生重大海洋环境污染事故的单位定期进行检查，
会同办理
-/
def check_aaa49c3aa5b6_34 : Rule := ⟨.joint, "生态环境主管部门", "会同有关部门", "对可能发生重大海洋环境污染事故的单位定期进行检查"⟩
theorem rule_aaa49c3aa5b6_34 (e : Evidence) :
    review check_aaa49c3aa5b6_34 e = .complete ↔ fulfilled check_aaa49c3aa5b6_34 e :=
  complete_iff check_aaa49c3aa5b6_34 e
example : tests check_aaa49c3aa5b6_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第四十一条（节选）　任何单位和个人发现燃气安全事故或者安全事故隐患，应当立即向燃气经营者或者城市管理、应急管理等部门报告。
立即办理
-/
def check_802428894222_41 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者安全事故隐患，", "立即", "向燃气经营者或者城市管理、应急管理等部门报告"⟩
theorem rule_802428894222_41 (e : Evidence) :
    review check_802428894222_41 e = .complete ↔ fulfilled check_802428894222_41 e :=
  complete_iff check_802428894222_41 e
example : tests check_802428894222_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十七条（节选）　发生安全事故或者其他突发事件时，物业服务人应当及时采取应急措施，
及时办理
-/
def check_8eaa158c8689_57 : Rule := ⟨.time, "发生安全事故或者其他突发事件时，物业服务人", "及时", "采取应急措施"⟩
theorem rule_8eaa158c8689_57 (e : Evidence) :
    review check_8eaa158c8689_57 e = .complete ↔ fulfilled check_8eaa158c8689_57 e :=
  complete_iff check_8eaa158c8689_57 e
example : tests check_8eaa158c8689_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十六条（节选）　获悉突发事件信息的单位和个人应当立即通过110、119、120等紧急求助电话报告或者向有关主管部门报告。
立即办理
-/
def check_4cd48f082797_26 : Rule := ⟨.time, "获悉突发事件信息的单位和个人", "立即", "通过110、119、120等紧急求助电话报告或者向有关主管部门报告"⟩
theorem rule_4cd48f082797_26 (e : Evidence) :
    review check_4cd48f082797_26 e = .complete ↔ fulfilled check_4cd48f082797_26 e :=
  complete_iff check_4cd48f082797_26 e
example : tests check_4cd48f082797_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十七条（节选）　自然灾害、事故灾难或者公共卫生事件发生后，受到危害的单位应当立即组织本单位应急救援力量救助受害人员，
立即办理
-/
def check_4cd48f082797_37 : Rule := ⟨.time, "自然灾害、事故灾难或者公共卫生事件发生后，受到危害的单位", "立即", "组织本单位应急救援力量救助受害人员"⟩
theorem rule_4cd48f082797_37 (e : Evidence) :
    review check_4cd48f082797_37 e = .complete ↔ fulfilled check_4cd48f082797_37 e :=
  complete_iff check_4cd48f082797_37 e
example : tests check_4cd48f082797_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十八条（节选）　突发事件发生后，铁路、道路、轨道交通、水路、航空等运输经营管理单位应当立即采取应急交通运输综合保障措施，
立即办理
-/
def check_4cd48f082797_38 : Rule := ⟨.time, "突发事件发生后，铁路、道路、轨道交通、水路、航空等运输经营管理单位", "立即", "采取应急交通运输综合保障措施"⟩
theorem rule_4cd48f082797_38 (e : Evidence) :
    review check_4cd48f082797_38 e = .complete ↔ fulfilled check_4cd48f082797_38 e :=
  complete_iff check_4cd48f082797_38 e
example : tests check_4cd48f082797_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四十一条（节选）　突发事件处置工作结束后，市、区（市）人民政府应当及时评估突发事件造成的损失，
及时办理
-/
def check_4cd48f082797_41 : Rule := ⟨.time, "突发事件处置工作结束后，市、区（市）人民政府", "及时", "评估突发事件造成的损失"⟩
theorem rule_4cd48f082797_41 (e : Evidence) :
    review check_4cd48f082797_41 e = .complete ↔ fulfilled check_4cd48f082797_41 e :=
  complete_iff check_4cd48f082797_41 e
example : tests check_4cd48f082797_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第六条（节选）　市、有关区（市）教育部门应当会同人力资源社会保障、发展改革部门编制职业教育发展规划，
会同办理
-/
def check_7b4a8b7eb0a5_6 : Rule := ⟨.joint, "市、有关区（市）教育部门", "会同人力资源社会保障、发展改革部门", "编制职业教育发展规划"⟩
theorem rule_7b4a8b7eb0a5_6 (e : Evidence) :
    review check_7b4a8b7eb0a5_6 e = .complete ↔ fulfilled check_7b4a8b7eb0a5_6 e :=
  complete_iff check_7b4a8b7eb0a5_6 e
example : tests check_7b4a8b7eb0a5_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十七条（节选）　轨道交通建设影响道路通行的，轨道交通管理机构应当会同城市管理、公安、交通运输等部门制定占路和交通疏解方案，
会同办理
-/
def check_b80a31a8a63a_17 : Rule := ⟨.joint, "轨道交通建设影响道路通行的，轨道交通管理机构", "会同城市管理、公安、交通运输等部门", "制定占路和交通疏解方案"⟩
theorem rule_b80a31a8a63a_17 (e : Evidence) :
    review check_b80a31a8a63a_17 e = .complete ↔ fulfilled check_b80a31a8a63a_17 e :=
  complete_iff check_b80a31a8a63a_17 e
example : tests check_b80a31a8a63a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第四十八条（节选）　因节假日、大型群众活动等原因导致客流量上升的，轨道交通经营单位应当及时增加运力，
及时办理
-/
def check_b80a31a8a63a_48 : Rule := ⟨.time, "因节假日、大型群众活动等原因导致客流量上升的，轨道交通经营单位", "及时", "增加运力"⟩
theorem rule_b80a31a8a63a_48 (e : Evidence) :
    review check_b80a31a8a63a_48 e = .complete ↔ fulfilled check_b80a31a8a63a_48 e :=
  complete_iff check_b80a31a8a63a_48 e
example : tests check_b80a31a8a63a_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第四条（节选）　市人民代表大会代表或者市人民代表大会常务委员会组成人员依照法定程序，就预算、决算中的有关问题提出询问或者质询，市人民政府或者有关部门应当及时给予答复。
及时办理
-/
def check_b6efe121ab1a_4 : Rule := ⟨.time, "市人民代表大会代表或者市人民代表大会常务委员会组成人员依照法定程序，就预算、决算中的有关问题提出询问或者质询，市人民政府或者有关部门", "及时", "给予答复"⟩
theorem rule_b6efe121ab1a_4 (e : Evidence) :
    review check_b6efe121ab1a_4 e = .complete ↔ fulfilled check_b6efe121ab1a_4 e :=
  complete_iff check_b6efe121ab1a_4 e
example : tests check_b6efe121ab1a_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第十八条（节选）　市人民政府财政部门应当及时向市人民代表大会财政经济委员会通报部门预算编制情况。
及时办理
-/
def check_b6efe121ab1a_18 : Rule := ⟨.time, "市人民政府财政部门", "及时", "向市人民代表大会财政经济委员会通报部门预算编制情况"⟩
theorem rule_b6efe121ab1a_18 (e : Evidence) :
    review check_b6efe121ab1a_18 e = .complete ↔ fulfilled check_b6efe121ab1a_18 e :=
  complete_iff check_b6efe121ab1a_18 e
example : tests check_b6efe121ab1a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第六条（节选）　市、区（市）人民政府应当每年向本级人民代表大会及其常务委员会报告预算绩效管理情况。
逐年办理
-/
def check_a4cb8e30f921_6 : Rule := ⟨.period, "市、区（市）人民政府", "每年", "向本级人民代表大会及其常务委员会报告预算绩效管理情况"⟩
theorem rule_a4cb8e30f921_6 (e : Evidence) :
    review check_a4cb8e30f921_6 e = .complete ↔ fulfilled check_a4cb8e30f921_6 e :=
  complete_iff check_a4cb8e30f921_6 e
example : tests check_a4cb8e30f921_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第三十四条（节选）　对发现的不属于本机关、部门职责范围的违法违规问题，应当及时移交相关部门依法处理。
及时办理
-/
def check_a4cb8e30f921_34 : Rule := ⟨.time, "对发现的不属于本机关、部门职责范围的违法违规问题，", "及时", "移交相关部门依法处理"⟩
theorem rule_a4cb8e30f921_34 (e : Evidence) :
    review check_a4cb8e30f921_34 e = .complete ↔ fulfilled check_a4cb8e30f921_34 e :=
  complete_iff check_a4cb8e30f921_34 e
example : tests check_a4cb8e30f921_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第九条（节选）　各级人民政府及其有关部门应当向社会公开举报渠道，
社会公开
-/
def check_018cd44129b4_9 : Rule := ⟨.publicNotice, "各级人民政府及其有关部门", "向社会", "公开举报渠道"⟩
theorem rule_018cd44129b4_9 (e : Evidence) :
    review check_018cd44129b4_9 e = .complete ↔ fulfilled check_018cd44129b4_9 e :=
  complete_iff check_018cd44129b4_9 e
example : tests check_018cd44129b4_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
