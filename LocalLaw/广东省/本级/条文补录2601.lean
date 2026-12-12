import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第四十四条（节选）　公共文化设施管理单位违反本条例第十四条或者第十五条第一款规定，未按照规定建立和执行服务公示制度或者未按照规定向社会公布本设施上一年度公共文化服务开展情况的，由主管部门责令改正。
责令事项核对
-/
def check_984b277318d8_44 : Rule := ⟨"公共文化设施管理单位违反本条例第十四条或者第十五条第一款规定，未按照规定建立和执行服务公示制度或者未按照规定向社会公布本设施上一年度公共文化服务开展情况的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_984b277318d8_44 (e : Evidence) :
    review check_984b277318d8_44 e = .matched ↔ matched check_984b277318d8_44 e :=
  matched_iff check_984b277318d8_44 e
example : tests check_984b277318d8_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第八十一条（节选）　违反本条例第十一条规定，未按照规划要求配套建设养老服务设施的，由县级以上人民政府自然资源行政主管部门责令限期改正，
限期指令核对
-/
def check_5097f06455cc_81 : Rule := ⟨"违反本条例第十一条规定，未按照规划要求配套建设养老服务设施的", "县级以上人民政府自然资源行政主管部门", "", .deadline, "改正"⟩
theorem rule_5097f06455cc_81 (e : Evidence) :
    review check_5097f06455cc_81 e = .matched ↔ matched check_5097f06455cc_81 e :=
  matched_iff check_5097f06455cc_81 e
example : tests check_5097f06455cc_81 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第五十条（节选）　用人单位的规章制度规定了罚款内容，或者其扣减工资的规定没有法律、法规依据的，由人力资源社会保障行政部门责令改正，
责令事项核对
-/
def check_65bb8addd3c0_50 : Rule := ⟨"用人单位的规章制度规定了罚款内容，或者其扣减工资的规定没有法律、法规依据的", "人力资源社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_65bb8addd3c0_50 (e : Evidence) :
    review check_65bb8addd3c0_50 e = .matched ↔ matched check_65bb8addd3c0_50 e :=
  matched_iff check_65bb8addd3c0_50 e
example : tests check_65bb8addd3c0_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第三十六条（节选）　违反本条例规定，擅自收费或者超标准收费的，由价格主管部门责令改正，
责令事项核对
-/
def check_39cdaeadabad_36 : Rule := ⟨"违反本条例规定，擅自收费或者超标准收费的", "价格主管部门", "", .unmarked, "改正"⟩
theorem rule_39cdaeadabad_36 (e : Evidence) :
    review check_39cdaeadabad_36 e = .matched ↔ matched check_39cdaeadabad_36 e :=
  matched_iff check_39cdaeadabad_36 e
example : tests check_39cdaeadabad_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第七十九条（节选）　建设单位或者个人违反本条例第二十八条规定，未依法办理规划许可审批手续建设地下建筑物、构筑物的，或者擅自改变经许可审批确定的地下空间的使用功能、高度、层数和面积的，由当地城市、县人民政府城乡规划主管部门责令停止建设，
责令事项核对
-/
def check_af315c3996bd_79 : Rule := ⟨"建设单位或者个人违反本条例第二十八条规定，未依法办理规划许可审批手续建设地下建筑物、构筑物的，或者擅自改变经许可审批确定的地下空间的使用功能、高度、层数和面积的", "当地城市、县人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_af315c3996bd_79 (e : Evidence) :
    review check_af315c3996bd_79 e = .matched ↔ matched check_af315c3996bd_79 e :=
  matched_iff check_af315c3996bd_79 e
example : tests check_af315c3996bd_79 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第八十一条（节选）　建设单位或者个人违反本条例第四十一条第四款规定，未按照规定设置建设工程规划许可公告牌的，由当地城市、县人民政府城乡规划主管部门责令限期改正；
限期指令核对
-/
def check_af315c3996bd_81 : Rule := ⟨"建设单位或者个人违反本条例第四十一条第四款规定，未按照规定设置建设工程规划许可公告牌的", "当地城市、县人民政府城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_af315c3996bd_81 (e : Evidence) :
    review check_af315c3996bd_81 e = .matched ↔ matched check_af315c3996bd_81 e :=
  matched_iff check_af315c3996bd_81 e
example : tests check_af315c3996bd_81 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第三十七条（节选）　违反本条例第十八条规定，未在规定时间内完成附属绿化工程建设的，由县级以上人民政府城市绿化主管部门责令限期改正；
限期指令核对
-/
def check_1048d414593e_37 : Rule := ⟨"违反本条例第十八条规定，未在规定时间内完成附属绿化工程建设的", "县级以上人民政府城市绿化主管部门", "", .deadline, "改正"⟩
theorem rule_1048d414593e_37 (e : Evidence) :
    review check_1048d414593e_37 e = .matched ↔ matched check_1048d414593e_37 e :=
  matched_iff check_1048d414593e_37 e
example : tests check_1048d414593e_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十六条（节选）　违反本条例第二十条第二款规定，宗教活动场所筹备期间或者筹备完成后未办理登记手续对外开放或者组织开展宗教活动的，由宗教事务部门责令改正；
责令事项核对
-/
def check_64a6d65d61f0_46 : Rule := ⟨"违反本条例第二十条第二款规定，宗教活动场所筹备期间或者筹备完成后未办理登记手续对外开放或者组织开展宗教活动的", "宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_64a6d65d61f0_46 (e : Evidence) :
    review check_64a6d65d61f0_46 e = .matched ↔ matched check_64a6d65d61f0_46 e :=
  matched_iff check_64a6d65d61f0_46 e
example : tests check_64a6d65d61f0_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十七条（节选）　违反本办法第六十二条第一款规定，新建、改建、扩建城镇道路、公共建筑、公共交通设施、居住建筑、居住区，不符合无障碍设施工程建设标准的，或者未按规定对通道进行无障碍改造、未按规定设置专用停车位的，由住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_effc2d126e0f_77 : Rule := ⟨"违反本办法第六十二条第一款规定，新建、改建、扩建城镇道路、公共建筑、公共交通设施、居住建筑、居住区，不符合无障碍设施工程建设标准的，或者未按规定对通道进行无障碍改造、未按规定设置专用停车位的", "住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_effc2d126e0f_77 (e : Evidence) :
    review check_effc2d126e0f_77 e = .matched ↔ matched check_effc2d126e0f_77 e :=
  matched_iff check_effc2d126e0f_77 e
example : tests check_effc2d126e0f_77 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第四十三条（节选）　机关、团体、企业、事业等单位和消防安全重点单位未履行本办法第九条规定的消防安全职责的，由消防救援机构责令限期改正，
限期指令核对
-/
def check_376e2d9f083a_43 : Rule := ⟨"机关、团体、企业、事业等单位和消防安全重点单位未履行本办法第九条规定的消防安全职责的", "消防救援机构", "", .deadline, "改正"⟩
theorem rule_376e2d9f083a_43 (e : Evidence) :
    review check_376e2d9f083a_43 e = .matched ↔ matched check_376e2d9f083a_43 e :=
  matched_iff check_376e2d9f083a_43 e
example : tests check_376e2d9f083a_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第五十三条（节选）　违反本办法第十一条第一款、第二十五条第二款规定，不按要求保持计量标准考核证书获证条件的或者计量认证条件的，由计量行政主管部门责令限期改正；
限期指令核对
-/
def check_ee598fe0c04e_53 : Rule := ⟨"违反本办法第十一条第一款、第二十五条第二款规定，不按要求保持计量标准考核证书获证条件的或者计量认证条件的", "计量行政主管部门", "", .deadline, "改正"⟩
theorem rule_ee598fe0c04e_53 (e : Evidence) :
    review check_ee598fe0c04e_53 e = .matched ↔ matched check_ee598fe0c04e_53 e :=
  matched_iff check_ee598fe0c04e_53 e
example : tests check_ee598fe0c04e_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第四十五条（节选）　家庭教育指导机构、中小学校、幼儿园违反本条例规定，不履行或者不正确履行家庭教育指导服务职责的，由主管部门责令限期改正；
限期指令核对
-/
def check_b7f049e921a7_45 : Rule := ⟨"家庭教育指导机构、中小学校、幼儿园违反本条例规定，不履行或者不正确履行家庭教育指导服务职责的", "主管部门", "", .deadline, "改正"⟩
theorem rule_b7f049e921a7_45 (e : Evidence) :
    review check_b7f049e921a7_45 e = .matched ↔ matched check_b7f049e921a7_45 e :=
  matched_iff check_b7f049e921a7_45 e
example : tests check_b7f049e921a7_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第四十七条（节选）　快递经营企业及其分支机构违反本条例第十八条第二款规定，未在快递末端网点标明开办者或者经营品牌信息的，由邮政管理机构责令改正，
责令事项核对
-/
def check_cddbaa8c4725_47 : Rule := ⟨"快递经营企业及其分支机构违反本条例第十八条第二款规定，未在快递末端网点标明开办者或者经营品牌信息的", "邮政管理机构", "", .unmarked, "改正"⟩
theorem rule_cddbaa8c4725_47 (e : Evidence) :
    review check_cddbaa8c4725_47 e = .matched ↔ matched check_cddbaa8c4725_47 e :=
  matched_iff check_cddbaa8c4725_47 e
example : tests check_cddbaa8c4725_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第四十八条（节选）　快递经营企业违反本条例第二十九条规定，未按照规定及时报送统计资料，未保证统计资料的真实、准确、完整，转移、隐匿、篡改、毁弃原始记录和凭证等资料的，由邮政管理机构责令改正；
责令事项核对
-/
def check_cddbaa8c4725_48 : Rule := ⟨"快递经营企业违反本条例第二十九条规定，未按照规定及时报送统计资料，未保证统计资料的真实、准确、完整，转移、隐匿、篡改、毁弃原始记录和凭证等资料的", "邮政管理机构", "", .unmarked, "改正"⟩
theorem rule_cddbaa8c4725_48 (e : Evidence) :
    review check_cddbaa8c4725_48 e = .matched ↔ matched check_cddbaa8c4725_48 e :=
  matched_iff check_cddbaa8c4725_48 e
example : tests check_cddbaa8c4725_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第三十条（节选）　违反本条例第二十二条第三款第一项规定，涂改、倒卖、出租、出借成品油零售经营批准证书或者以其他形式非法转让成品油零售经营批准证书的，由县级以上人民政府成品油流通主管部门责令限期改正，
限期指令核对
-/
def check_c1cb9277218b_30 : Rule := ⟨"违反本条例第二十二条第三款第一项规定，涂改、倒卖、出租、出借成品油零售经营批准证书或者以其他形式非法转让成品油零售经营批准证书的", "县级以上人民政府成品油流通主管部门", "", .deadline, "改正"⟩
theorem rule_c1cb9277218b_30 (e : Evidence) :
    review check_c1cb9277218b_30 e = .matched ↔ matched check_c1cb9277218b_30 e :=
  matched_iff check_c1cb9277218b_30 e
example : tests check_c1cb9277218b_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第三十条（节选）　擅自改建或者拆迁公共文化设施的，由县级以上自然资源行政主管部门责令限期改正；
限期指令核对
-/
def check_296539ecca20_30 : Rule := ⟨"擅自改建或者拆迁公共文化设施的", "县级以上自然资源行政主管部门", "", .deadline, "改正"⟩
theorem rule_296539ecca20_30 (e : Evidence) :
    review check_296539ecca20_30 e = .matched ↔ matched check_296539ecca20_30 e :=
  matched_iff check_296539ecca20_30 e
example : tests check_296539ecca20_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第五十七条（节选）　违反本条例第二十条规定，利用公共资源建设的景区对符合条件的旅游者未实行门票减免的，由市场监督管理部门责令限期改正；
限期指令核对
-/
def check_42272f657f0e_57 : Rule := ⟨"违反本条例第二十条规定，利用公共资源建设的景区对符合条件的旅游者未实行门票减免的", "市场监督管理部门", "", .deadline, "改正"⟩
theorem rule_42272f657f0e_57 (e : Evidence) :
    review check_42272f657f0e_57 e = .matched ↔ matched check_42272f657f0e_57 e :=
  matched_iff check_42272f657f0e_57 e
example : tests check_42272f657f0e_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第六十一条（节选）　任何单位和个人违反第三十一条第二款规定，向未成年人提供烟草或者仿烟草制品的产品，或者涉及暴力、色情、恐怖、血腥等危害未成年人身心健康的产品的，由相关行政主管部门责令改正，
责令事项核对
-/
def check_a2efe1393b67_61 : Rule := ⟨"任何单位和个人违反第三十一条第二款规定，向未成年人提供烟草或者仿烟草制品的产品，或者涉及暴力、色情、恐怖、血腥等危害未成年人身心健康的产品的", "相关行政主管部门", "", .unmarked, "改正"⟩
theorem rule_a2efe1393b67_61 (e : Evidence) :
    review check_a2efe1393b67_61 e = .matched ↔ matched check_a2efe1393b67_61 e :=
  matched_iff check_a2efe1393b67_61 e
example : tests check_a2efe1393b67_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第六十条（节选）　违反本条例第十六条第二款、第五十二条第三款规定，擅自移动、毁坏保护设施的，由县级以上人民政府林业主管部门、城市古树名木主管部门责令恢复原状。
责令事项核对
-/
def check_3dc273cf44ae_60 : Rule := ⟨"违反本条例第十六条第二款、第五十二条第三款规定，擅自移动、毁坏保护设施的", "县级以上人民政府林业主管部门、城市古树名木主管部门", "", .unmarked, "恢复原状"⟩
theorem rule_3dc273cf44ae_60 (e : Evidence) :
    review check_3dc273cf44ae_60 e = .matched ↔ matched check_3dc273cf44ae_60 e :=
  matched_iff check_3dc273cf44ae_60 e
example : tests check_3dc273cf44ae_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第三十八条（节选）　违反本条例第十七条第二款规定，港口经营人为无船舶营业运输证的船舶或者超越经营范围的船舶、企业提供服务的，由县级以上人民政府港口行政管理部门责令改正，
责令事项核对
-/
def check_5cb5fa1f73a2_38 : Rule := ⟨"违反本条例第十七条第二款规定，港口经营人为无船舶营业运输证的船舶或者超越经营范围的船舶、企业提供服务的", "县级以上人民政府港口行政管理部门", "", .unmarked, "改正"⟩
theorem rule_5cb5fa1f73a2_38 (e : Evidence) :
    review check_5cb5fa1f73a2_38 e = .matched ↔ matched check_5cb5fa1f73a2_38 e :=
  matched_iff check_5cb5fa1f73a2_38 e
example : tests check_5cb5fa1f73a2_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第六十四条（节选）　未经批准，擅自挖掘公路、占用公路施工或者从事其他影响公路交通安全活动的，由交通主管部门责令停止违法行为，
责令事项核对
-/
def check_9798e26ad56c_64 : Rule := ⟨"未经批准，擅自挖掘公路、占用公路施工或者从事其他影响公路交通安全活动的", "交通主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_9798e26ad56c_64 (e : Evidence) :
    review check_9798e26ad56c_64 e = .matched ↔ matched check_9798e26ad56c_64 e :=
  matched_iff check_9798e26ad56c_64 e
example : tests check_9798e26ad56c_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第六十三条（节选）　违反本条例第二十六条规定，道路运输站场经营者未按照交通运输主管部门的规定报送运营信息的，由县级以上人民政府交通运输主管部门责令改正，
责令事项核对
-/
def check_853061e5b1f4_63 : Rule := ⟨"违反本条例第二十六条规定，道路运输站场经营者未按照交通运输主管部门的规定报送运营信息的", "县级以上人民政府交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_853061e5b1f4_63 (e : Evidence) :
    review check_853061e5b1f4_63 e = .matched ↔ matched check_853061e5b1f4_63 e :=
  matched_iff check_853061e5b1f4_63 e
example : tests check_853061e5b1f4_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第七十条（节选）　违反本条例第四十三条规定，道路运输从业人员将从业资格证件转借他人使用或者将道路运输车辆交给无相应从业资格人员经营的，由县级以上人民政府交通运输主管部门责令改正，
责令事项核对
-/
def check_853061e5b1f4_70 : Rule := ⟨"违反本条例第四十三条规定，道路运输从业人员将从业资格证件转借他人使用或者将道路运输车辆交给无相应从业资格人员经营的", "县级以上人民政府交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_853061e5b1f4_70 (e : Evidence) :
    review check_853061e5b1f4_70 e = .matched ↔ matched check_853061e5b1f4_70 e :=
  matched_iff check_853061e5b1f4_70 e
example : tests check_853061e5b1f4_70 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第四十三条（节选）　违反本条例规定，一般建设工程未按照地震烈度区划图或者地震动参数区划图所确定的抗震设防要求进行抗震设防的，或者在地震小区划范围内而未按照地震小区划图所确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令限期改正。
限期指令核对
-/
def check_eb38f7e91d65_43 : Rule := ⟨"违反本条例规定，一般建设工程未按照地震烈度区划图或者地震动参数区划图所确定的抗震设防要求进行抗震设防的，或者在地震小区划范围内而未按照地震小区划图所确定的抗震设防要求进行抗震设防的", "县级以上人民政府地震工作主管部门", "", .deadline, "改正"⟩
theorem rule_eb38f7e91d65_43 (e : Evidence) :
    review check_eb38f7e91d65_43 e = .matched ↔ matched check_eb38f7e91d65_43 e :=
  matched_iff check_eb38f7e91d65_43 e
example : tests check_eb38f7e91d65_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第二十一条（节选）　违反本条例第六条、第八条第二款、第九条第二款规定的，由审计机关责令改正，
责令事项核对
-/
def check_25e18ebc5137_21 : Rule := ⟨"违反本条例第六条、第八条第二款、第九条第二款规定的", "审计机关", "", .unmarked, "改正"⟩
theorem rule_25e18ebc5137_21 (e : Evidence) :
    review check_25e18ebc5137_21 e = .matched ↔ matched check_25e18ebc5137_21 e :=
  matched_iff check_25e18ebc5137_21 e
example : tests check_25e18ebc5137_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第五十七条（节选）　学校委托中介机构或者个人代为组织和管理实习的，由教育行政主管部门责令改正，
责令事项核对
-/
def check_ba9d2c273243_57 : Rule := ⟨"学校委托中介机构或者个人代为组织和管理实习的", "教育行政主管部门", "", .unmarked, "改正"⟩
theorem rule_ba9d2c273243_57 (e : Evidence) :
    review check_ba9d2c273243_57 e = .matched ↔ matched check_ba9d2c273243_57 e :=
  matched_iff check_ba9d2c273243_57 e
example : tests check_ba9d2c273243_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
