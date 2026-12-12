import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第十八条（节选）　专业技术人员所在单位或者代理人事档案的人才交流机构，不记载或者不如实记载专业技术人员接受继续教育情况的，由人力资源和社会保障部门责令改正。
责令事项核对
-/
def check_a0da3fb73045_18 : Rule := ⟨"专业技术人员所在单位或者代理人事档案的人才交流机构，不记载或者不如实记载专业技术人员接受继续教育情况的", "人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_a0da3fb73045_18 (e : Evidence) :
    review check_a0da3fb73045_18 e = .matched ↔ matched check_a0da3fb73045_18 e :=
  matched_iff check_a0da3fb73045_18 e
example : tests check_a0da3fb73045_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第四十四条（节选）　违反本条例第十二条规定，销售者销售的进口产品标识不符合要求，或者未按照规定标明组装或者分装企业的名称、地址，或者未按照规定附有说明书的，由工商行政管理部门责令改正；
责令事项核对
-/
def check_0dd2d8b7571c_44 : Rule := ⟨"违反本条例第十二条规定，销售者销售的进口产品标识不符合要求，或者未按照规定标明组装或者分装企业的名称、地址，或者未按照规定附有说明书的", "工商行政管理部门", "", .unmarked, "改正"⟩
theorem rule_0dd2d8b7571c_44 (e : Evidence) :
    review check_0dd2d8b7571c_44 e = .matched ↔ matched check_0dd2d8b7571c_44 e :=
  matched_iff check_0dd2d8b7571c_44 e
example : tests check_0dd2d8b7571c_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第四十七条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；
责令事项核对
-/
def check_36aa6ed1d30c_47 : Rule := ⟨"公共人力资源服务机构违反本条例规定的", "上级主管机关", "", .unmarked, "改正"⟩
theorem rule_36aa6ed1d30c_47 (e : Evidence) :
    review check_36aa6ed1d30c_47 e = .matched ↔ matched check_36aa6ed1d30c_47 e :=
  matched_iff check_36aa6ed1d30c_47 e
example : tests check_36aa6ed1d30c_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第四十九条（节选）　违反本条例第十二条第一项规定，非法侵占电力建设或已纳入电网专项规划用地的，由国土房管行政管理部门责令限期改正；
限期指令核对
-/
def check_9b38fdc929af_49 : Rule := ⟨"违反本条例第十二条第一项规定，非法侵占电力建设或已纳入电网专项规划用地的", "国土房管行政管理部门", "", .deadline, "改正"⟩
theorem rule_9b38fdc929af_49 (e : Evidence) :
    review check_9b38fdc929af_49 e = .matched ↔ matched check_9b38fdc929af_49 e :=
  matched_iff check_9b38fdc929af_49 e
example : tests check_9b38fdc929af_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第二十二条（节选）　在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由有关行政主管部门依法责令改正，
责令事项核对
-/
def check_a891e7501187_22 : Rule := ⟨"在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的", "有关行政主管部门", "依法", .unmarked, "改正"⟩
theorem rule_a891e7501187_22 (e : Evidence) :
    review check_a891e7501187_22 e = .matched ↔ matched check_a891e7501187_22 e :=
  matched_iff check_a891e7501187_22 e
example : tests check_a891e7501187_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第六十六条（节选）　违反本条例第三十九条、第四十条规定的，由卫生健康主管部门责令改正，
责令事项核对
-/
def check_7f757487f8e1_66 : Rule := ⟨"违反本条例第三十九条、第四十条规定的", "卫生健康主管部门", "", .unmarked, "改正"⟩
theorem rule_7f757487f8e1_66 (e : Evidence) :
    review check_7f757487f8e1_66 e = .matched ↔ matched check_7f757487f8e1_66 e :=
  matched_iff check_7f757487f8e1_66 e
example : tests check_7f757487f8e1_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第六十条（节选）　按揭贷款发放银行违反本条例第二十条规定未按期划款的，由金融监管部门责令限期改正，
限期指令核对
-/
def check_5ac1555f3637_60 : Rule := ⟨"按揭贷款发放银行违反本条例第二十条规定未按期划款的", "金融监管部门", "", .deadline, "改正"⟩
theorem rule_5ac1555f3637_60 (e : Evidence) :
    review check_5ac1555f3637_60 e = .matched ↔ matched check_5ac1555f3637_60 e :=
  matched_iff check_5ac1555f3637_60 e
example : tests check_5ac1555f3637_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第七十五条（节选）　违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_01c5111672d9_75 : Rule := ⟨"违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_01c5111672d9_75 (e : Evidence) :
    review check_01c5111672d9_75 e = .matched ↔ matched check_01c5111672d9_75 e :=
  matched_iff check_01c5111672d9_75 e
example : tests check_01c5111672d9_75 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第八十条（节选）　违反本条例规定，在矿产资源开采过程中未采取措施防治扬尘污染的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_01c5111672d9_80 : Rule := ⟨"违反本条例规定，在矿产资源开采过程中未采取措施防治扬尘污染的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_01c5111672d9_80 (e : Evidence) :
    review check_01c5111672d9_80 e = .matched ↔ matched check_01c5111672d9_80 e :=
  matched_iff check_01c5111672d9_80 e
example : tests check_01c5111672d9_80 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第二十一条（节选）　违反本办法规定，应当升挂国旗的机构和场所未按照要求升挂国旗的，由国旗主管部门责令改正。
责令事项核对
-/
def check_493407d72339_21 : Rule := ⟨"违反本办法规定，应当升挂国旗的机构和场所未按照要求升挂国旗的", "国旗主管部门", "", .unmarked, "改正"⟩
theorem rule_493407d72339_21 (e : Evidence) :
    review check_493407d72339_21 e = .matched ↔ matched check_493407d72339_21 e :=
  matched_iff check_493407d72339_21 e
example : tests check_493407d72339_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二十七条（节选）　违反本办法第十条的规定，所有者或使用者未按保护通知书履行法定义务的，由市或区县（自治县）文物行政部门责令限期改正；
限期指令核对
-/
def check_03ddb6e88d9a_27 : Rule := ⟨"违反本办法第十条的规定，所有者或使用者未按保护通知书履行法定义务的", "市或区县（自治县）文物行政部门", "", .deadline, "改正"⟩
theorem rule_03ddb6e88d9a_27 (e : Evidence) :
    review check_03ddb6e88d9a_27 e = .matched ↔ matched check_03ddb6e88d9a_27 e :=
  matched_iff check_03ddb6e88d9a_27 e
example : tests check_03ddb6e88d9a_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第四十三条（节选）　母婴保健机构及其工作人员违反本办法规定的，由同级卫生行政部门责令限期改正；
限期指令核对
-/
def check_e957d3c4857e_43 : Rule := ⟨"母婴保健机构及其工作人员违反本办法规定的", "同级卫生行政部门", "", .deadline, "改正"⟩
theorem rule_e957d3c4857e_43 (e : Evidence) :
    review check_e957d3c4857e_43 e = .matched ↔ matched check_e957d3c4857e_43 e :=
  matched_iff check_e957d3c4857e_43 e
example : tests check_e957d3c4857e_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第五十六条（节选）　违反本条例第十五条规定，对井盖等附属设施出现破损、移位或者丢失，有关产权单位或者其委托的管理单位未及时修复、正位或者补缺的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_c13323a40263_56 : Rule := ⟨"违反本条例第十五条规定，对井盖等附属设施出现破损、移位或者丢失，有关产权单位或者其委托的管理单位未及时修复、正位或者补缺的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_c13323a40263_56 (e : Evidence) :
    review check_c13323a40263_56 e = .matched ↔ matched check_c13323a40263_56 e :=
  matched_iff check_c13323a40263_56 e
example : tests check_c13323a40263_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五十三条（节选）　社会团体、企业事业单位等组织不履行文明行为促进工作责任的，由主管部门责令限期改正；
限期指令核对
-/
def check_5d1e7e210deb_53 : Rule := ⟨"社会团体、企业事业单位等组织不履行文明行为促进工作责任的", "主管部门", "", .deadline, "改正"⟩
theorem rule_5d1e7e210deb_53 (e : Evidence) :
    review check_5d1e7e210deb_53 e = .matched ↔ matched check_5d1e7e210deb_53 e :=
  matched_iff check_5d1e7e210deb_53 e
example : tests check_5d1e7e210deb_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五十四条（节选）　餐饮经营者违反本条例规定，未在显著位置张贴或者摆放节约用餐、反对浪费等标识的，由主管部门责令限期改正；
限期指令核对
-/
def check_5d1e7e210deb_54 : Rule := ⟨"餐饮经营者违反本条例规定，未在显著位置张贴或者摆放节约用餐、反对浪费等标识的", "主管部门", "", .deadline, "改正"⟩
theorem rule_5d1e7e210deb_54 (e : Evidence) :
    review check_5d1e7e210deb_54 e = .matched ↔ matched check_5d1e7e210deb_54 e :=
  matched_iff check_5d1e7e210deb_54 e
example : tests check_5d1e7e210deb_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第四十条（节选）　违反本条例第十七条规定，社会团体、企业制定团体标准、企业标准中的产品标准未明确产品抽样方法、检验方法及判定规则的，由市、区县（自治县）标准化行政主管部门责令限期改正；
限期指令核对
-/
def check_3439c55e06f6_40 : Rule := ⟨"违反本条例第十七条规定，社会团体、企业制定团体标准、企业标准中的产品标准未明确产品抽样方法、检验方法及判定规则的", "市、区县（自治县）标准化行政主管部门", "", .deadline, "改正"⟩
theorem rule_3439c55e06f6_40 (e : Evidence) :
    review check_3439c55e06f6_40 e = .matched ↔ matched check_3439c55e06f6_40 e :=
  matched_iff check_3439c55e06f6_40 e
example : tests check_3439c55e06f6_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第二十三条（节选）　将应当火化的遗体土葬，或者在公墓和农村的公益性墓地以外的其他地方埋葬遗体、建造坟墓的，由民政部门责令限期改正。
限期指令核对
-/
def check_30103694f75a_23 : Rule := ⟨"将应当火化的遗体土葬，或者在公墓和农村的公益性墓地以外的其他地方埋葬遗体、建造坟墓的", "民政部门", "", .deadline, "改正"⟩
theorem rule_30103694f75a_23 (e : Evidence) :
    review check_30103694f75a_23 e = .matched ↔ matched check_30103694f75a_23 e :=
  matched_iff check_30103694f75a_23 e
example : tests check_30103694f75a_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十五条（节选）　相关法律、法规没有行政处罚规定的，由机场管理机构责令改正，
责令事项核对
-/
def check_aeaff8dfa986_55 : Rule := ⟨"相关法律、法规没有行政处罚规定的", "机场管理机构", "", .unmarked, "改正"⟩
theorem rule_aeaff8dfa986_55 (e : Evidence) :
    review check_aeaff8dfa986_55 e = .matched ↔ matched check_aeaff8dfa986_55 e :=
  matched_iff check_aeaff8dfa986_55 e
example : tests check_aeaff8dfa986_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第五十五条（节选）　违反本条例规定，建设单位在城市管线工程覆土前未按规定进行竣工测绘的，由规划自然资源主管部门责令限期改正，
限期指令核对
-/
def check_df27ece25c7e_55 : Rule := ⟨"违反本条例规定，建设单位在城市管线工程覆土前未按规定进行竣工测绘的", "规划自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_df27ece25c7e_55 (e : Evidence) :
    review check_df27ece25c7e_55 e = .matched ↔ matched check_df27ece25c7e_55 e :=
  matched_iff check_df27ece25c7e_55 e
example : tests check_df27ece25c7e_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百零七条（节选）　专业单位违反本条例第八十条，未按照规定接收专业经营设施设备或者未按照规定对专业经营设施设备进行维修、养护、更新的，由物业所在地有关部门责令限期改正；
限期指令核对
-/
def check_53b44a05d5c7_107 : Rule := ⟨"专业单位违反本条例第八十条，未按照规定接收专业经营设施设备或者未按照规定对专业经营设施设备进行维修、养护、更新的", "物业所在地有关部门", "", .deadline, "改正"⟩
theorem rule_53b44a05d5c7_107 (e : Evidence) :
    review check_53b44a05d5c7_107 e = .matched ↔ matched check_53b44a05d5c7_107 e :=
  matched_iff check_53b44a05d5c7_107 e
example : tests check_53b44a05d5c7_107 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第五十五条（节选）　采取破坏性开采方法开采矿产资源的，由规划自然资源主管部门责令限期改正，
限期指令核对
-/
def check_6a8481b08d26_55 : Rule := ⟨"采取破坏性开采方法开采矿产资源的", "规划自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_6a8481b08d26_55 (e : Evidence) :
    review check_6a8481b08d26_55 e = .matched ↔ matched check_6a8481b08d26_55 e :=
  matched_iff check_6a8481b08d26_55 e
example : tests check_6a8481b08d26_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三十一条（节选）　行政机关及其工作人员违反本条例规定，非法增加企业负担的，由企业负担监督机构责令停止违法行为，
责令事项核对
-/
def check_e2af3ded93f5_31 : Rule := ⟨"行政机关及其工作人员违反本条例规定，非法增加企业负担的", "企业负担监督机构", "", .unmarked, "停止违法行为"⟩
theorem rule_e2af3ded93f5_31 (e : Evidence) :
    review check_e2af3ded93f5_31 e = .matched ↔ matched check_e2af3ded93f5_31 e :=
  matched_iff check_e2af3ded93f5_31 e
example : tests check_e2af3ded93f5_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十七条（节选）　养老机构向入住的老年人收取的保证金或者押金等费用，超出范围使用的，由民政部门责令改正；
责令事项核对
-/
def check_829fc067c267_67 : Rule := ⟨"养老机构向入住的老年人收取的保证金或者押金等费用，超出范围使用的", "民政部门", "", .unmarked, "改正"⟩
theorem rule_829fc067c267_67 (e : Evidence) :
    review check_829fc067c267_67 e = .matched ↔ matched check_829fc067c267_67 e :=
  matched_iff check_829fc067c267_67 e
example : tests check_829fc067c267_67 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第五十条（节选）　用人单位未给职工出具终止、解除劳动关系书面证明，或者未将职工的档案等相关资料分送社会保险机构和就业服务管理机构的，由人力资源和社会保障行政部门责令限期改正，
限期指令核对
-/
def check_a8a6f7291199_50 : Rule := ⟨"用人单位未给职工出具终止、解除劳动关系书面证明，或者未将职工的档案等相关资料分送社会保险机构和就业服务管理机构的", "人力资源和社会保障行政部门", "", .deadline, "改正"⟩
theorem rule_a8a6f7291199_50 (e : Evidence) :
    review check_a8a6f7291199_50 e = .matched ↔ matched check_a8a6f7291199_50 e :=
  matched_iff check_a8a6f7291199_50 e
example : tests check_a8a6f7291199_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第三十六条（节选）　收费单位有违反本条例第七条、第二十六条第九项至第十二项的规定或拒绝接受财政部门监督检查的，由财政部门责令改正，
责令事项核对
-/
def check_c7cd60342733_36 : Rule := ⟨"收费单位有违反本条例第七条、第二十六条第九项至第十二项的规定或拒绝接受财政部门监督检查的", "财政部门", "", .unmarked, "改正"⟩
theorem rule_c7cd60342733_36 (e : Evidence) :
    review check_c7cd60342733_36 e = .matched ↔ matched check_c7cd60342733_36 e :=
  matched_iff check_c7cd60342733_36 e
example : tests check_c7cd60342733_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十四条（节选）　违反本条例第十八条第二款规定，未经市卫生健康部门确认，擅自接受遗体的，由市卫生健康部门责令改正。
责令事项核对
-/
def check_68808a260b78_44 : Rule := ⟨"违反本条例第十八条第二款规定，未经市卫生健康部门确认，擅自接受遗体的", "市卫生健康部门", "", .unmarked, "改正"⟩
theorem rule_68808a260b78_44 (e : Evidence) :
    review check_68808a260b78_44 e = .matched ↔ matched check_68808a260b78_44 e :=
  matched_iff check_68808a260b78_44 e
example : tests check_68808a260b78_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
