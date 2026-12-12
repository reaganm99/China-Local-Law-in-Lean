import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第九十条（节选）　中介服务机构违反本条例第十六条第四款规定的，由有关部门责令改正，
责令事项核对
-/
def check_0b518ae15e59_90 : Rule := ⟨"中介服务机构违反本条例第十六条第四款规定的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_0b518ae15e59_90 (e : Evidence) :
    review check_0b518ae15e59_90 e = .matched ↔ matched check_0b518ae15e59_90 e :=
  matched_iff check_0b518ae15e59_90 e
example : tests check_0b518ae15e59_90 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第九十一条（节选）　供水、排水、供电、供气、通信网络等公用企事业单位未按照本条例第二十四条规定公开服务范围、标准、收费、流程、完成时限等信息，或者违法拒绝、中断服务的，由有关部门责令改正，
责令事项核对
-/
def check_0b518ae15e59_91 : Rule := ⟨"供水、排水、供电、供气、通信网络等公用企事业单位未按照本条例第二十四条规定公开服务范围、标准、收费、流程、完成时限等信息，或者违法拒绝、中断服务的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_0b518ae15e59_91 (e : Evidence) :
    review check_0b518ae15e59_91 e = .matched ↔ matched check_0b518ae15e59_91 e :=
  matched_iff check_0b518ae15e59_91 e
example : tests check_0b518ae15e59_91 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第三十五条（节选）　违反本条例第十九条第一款规定，未按照规定将车位、车库出售、出租，或者未按照规定公示信息的，由住房城乡建设行政管理部门责令限期改正，
限期指令核对
-/
def check_bf1f06d0e7b9_35 : Rule := ⟨"违反本条例第十九条第一款规定，未按照规定将车位、车库出售、出租，或者未按照规定公示信息的", "住房城乡建设行政管理部门", "", .deadline, "改正"⟩
theorem rule_bf1f06d0e7b9_35 (e : Evidence) :
    review check_bf1f06d0e7b9_35 e = .matched ↔ matched check_bf1f06d0e7b9_35 e :=
  matched_iff check_bf1f06d0e7b9_35 e
example : tests check_bf1f06d0e7b9_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十四条（节选）　违反本条例第二十五条第四款、第二十六条第二款、第三款规定，公共体育设施管理人未公告服务项目以及开放时间，未按规定向公众免费开放或者优惠开放公共体育设施的，由体育主管部门责令限期改正。
限期指令核对
-/
def check_f8e710213dd4_44 : Rule := ⟨"违反本条例第二十五条第四款、第二十六条第二款、第三款规定，公共体育设施管理人未公告服务项目以及开放时间，未按规定向公众免费开放或者优惠开放公共体育设施的", "体育主管部门", "", .deadline, "改正"⟩
theorem rule_f8e710213dd4_44 (e : Evidence) :
    review check_f8e710213dd4_44 e = .matched ↔ matched check_f8e710213dd4_44 e :=
  matched_iff check_f8e710213dd4_44 e
example : tests check_f8e710213dd4_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十五条（节选）　违反本条例第二十八条规定，公共体育设施管理和维护责任人未履行对公共体育设施的管理和维护责任的，由体育主管部门责令限期改正，
限期指令核对
-/
def check_f8e710213dd4_45 : Rule := ⟨"违反本条例第二十八条规定，公共体育设施管理和维护责任人未履行对公共体育设施的管理和维护责任的", "体育主管部门", "", .deadline, "改正"⟩
theorem rule_f8e710213dd4_45 (e : Evidence) :
    review check_f8e710213dd4_45 e = .matched ↔ matched check_f8e710213dd4_45 e :=
  matched_iff check_f8e710213dd4_45 e
example : tests check_f8e710213dd4_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第五十一条（节选）　违反本条例第二十一条规定，擅自改变公园用地使用性质的，由园林行政主管部门责令限期改正，
限期指令核对
-/
def check_7f49e8eb3eca_51 : Rule := ⟨"违反本条例第二十一条规定，擅自改变公园用地使用性质的", "园林行政主管部门", "", .deadline, "改正"⟩
theorem rule_7f49e8eb3eca_51 (e : Evidence) :
    review check_7f49e8eb3eca_51 e = .matched ↔ matched check_7f49e8eb3eca_51 e :=
  matched_iff check_7f49e8eb3eca_51 e
example : tests check_7f49e8eb3eca_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第五十八条（节选）　违反本条例第二十九条第一款第一项、第三项或者第二款规定进行建设活动，不符合保护规划，破坏传统格局和历史风貌的，由城市管理综合执法部门、镇人民政府责令停止建设，
责令事项核对
-/
def check_f9130055c8cc_58 : Rule := ⟨"违反本条例第二十九条第一款第一项、第三项或者第二款规定进行建设活动，不符合保护规划，破坏传统格局和历史风貌的", "城市管理综合执法部门、镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_f9130055c8cc_58 (e : Evidence) :
    review check_f9130055c8cc_58 e = .matched ↔ matched check_f9130055c8cc_58 e :=
  matched_iff check_f9130055c8cc_58 e
example : tests check_f9130055c8cc_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三十七条（节选）　用人单位违反本规定第十二条、第十三条第二款、第十四条第二款、第十五条第一款规定的，由卫生、人力资源和社会保障等有关行政管理部门责令改正，
责令事项核对
-/
def check_9b8b8c0ce158_37 : Rule := ⟨"用人单位违反本规定第十二条、第十三条第二款、第十四条第二款、第十五条第一款规定的", "卫生、人力资源和社会保障等有关行政管理部门", "", .unmarked, "改正"⟩
theorem rule_9b8b8c0ce158_37 (e : Evidence) :
    review check_9b8b8c0ce158_37 e = .matched ↔ matched check_9b8b8c0ce158_37 e :=
  matched_iff check_9b8b8c0ce158_37 e
example : tests check_9b8b8c0ce158_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第五十四条（节选）　学校违反本条例规定，未履行安全教育和管理职责的，由学校主管部门责令限期改正；
限期指令核对
-/
def check_ae4730b3c2da_54 : Rule := ⟨"学校违反本条例规定，未履行安全教育和管理职责的", "学校主管部门", "", .deadline, "改正"⟩
theorem rule_ae4730b3c2da_54 (e : Evidence) :
    review check_ae4730b3c2da_54 e = .matched ↔ matched check_ae4730b3c2da_54 e :=
  matched_iff check_ae4730b3c2da_54 e
example : tests check_ae4730b3c2da_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第六十条（节选）　生产经营单位违反本条例第三十三条第一款规定，未采取防暑降温措施、未配备急救药品和器材或者未合理安排作息时间的，由劳动部门责令限期改正；
限期指令核对
-/
def check_bf01e52da037_60 : Rule := ⟨"生产经营单位违反本条例第三十三条第一款规定，未采取防暑降温措施、未配备急救药品和器材或者未合理安排作息时间的", "劳动部门", "", .deadline, "改正"⟩
theorem rule_bf01e52da037_60 (e : Evidence) :
    review check_bf01e52da037_60 e = .matched ↔ matched check_bf01e52da037_60 e :=
  matched_iff check_bf01e52da037_60 e
example : tests check_bf01e52da037_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第五十五条（节选）　违反本条例第二十九条第四项规定，安装有计价器的巡游出租汽车，驾驶员未随车携带计价器检定合格证的，由负责质量技术监督工作的行政管理部门责令改正；
责令事项核对
-/
def check_78c65d315673_55 : Rule := ⟨"违反本条例第二十九条第四项规定，安装有计价器的巡游出租汽车，驾驶员未随车携带计价器检定合格证的", "负责质量技术监督工作的行政管理部门", "", .unmarked, "改正"⟩
theorem rule_78c65d315673_55 (e : Evidence) :
    review check_78c65d315673_55 e = .matched ↔ matched check_78c65d315673_55 e :=
  matched_iff check_78c65d315673_55 e
example : tests check_78c65d315673_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第二十九条（节选）　违反本条例第十四条规定，不向服务对象说明情况的，由市房地产行政主管部门责令限期改正，
限期指令核对
-/
def check_b8ecd6139c28_29 : Rule := ⟨"违反本条例第十四条规定，不向服务对象说明情况的", "市房地产行政主管部门", "", .deadline, "改正"⟩
theorem rule_b8ecd6139c28_29 (e : Evidence) :
    review check_b8ecd6139c28_29 e = .matched ↔ matched check_b8ecd6139c28_29 e :=
  matched_iff check_b8ecd6139c28_29 e
example : tests check_b8ecd6139c28_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第三十条（节选）　违反本条例第十九条第一款规定，聘用未取得职业资格证书的人员从事中介服务活动的，由市房地产行政主管部门责令限期改正，
限期指令核对
-/
def check_b8ecd6139c28_30 : Rule := ⟨"违反本条例第十九条第一款规定，聘用未取得职业资格证书的人员从事中介服务活动的", "市房地产行政主管部门", "", .deadline, "改正"⟩
theorem rule_b8ecd6139c28_30 (e : Evidence) :
    review check_b8ecd6139c28_30 e = .matched ↔ matched check_b8ecd6139c28_30 e :=
  matched_iff check_b8ecd6139c28_30 e
example : tests check_b8ecd6139c28_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第四十二条（节选）　违反本条例第十九条第一款规定，监理单位未按照规定进行监理的，由住房城乡建设行政主管部门责令限期改正，
限期指令核对
-/
def check_f9097eda5949_42 : Rule := ⟨"违反本条例第十九条第一款规定，监理单位未按照规定进行监理的", "住房城乡建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_f9097eda5949_42 (e : Evidence) :
    review check_f9097eda5949_42 e = .matched ↔ matched check_f9097eda5949_42 e :=
  matched_iff check_f9097eda5949_42 e
example : tests check_f9097eda5949_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十九条（节选）　违反本条例第三十六条规定，编造、传播有关民营经济组织及其经营管理者的虚假信息和误导性信息，或者恶意发布负面报道、评论，并以删帖、消除影响为名索要财物、要求投放广告和开展商业合作等行为的，由有关部门责令改正，
责令事项核对
-/
def check_74a02a9f1691_39 : Rule := ⟨"违反本条例第三十六条规定，编造、传播有关民营经济组织及其经营管理者的虚假信息和误导性信息，或者恶意发布负面报道、评论，并以删帖、消除影响为名索要财物、要求投放广告和开展商业合作等行为的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_74a02a9f1691_39 (e : Evidence) :
    review check_74a02a9f1691_39 e = .matched ↔ matched check_74a02a9f1691_39 e :=
  matched_iff check_74a02a9f1691_39 e
example : tests check_74a02a9f1691_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第四十条（节选）　违反本条例第三十七条规定，行业协会、商会等社会组织和社会服务机构没有法律、法规依据，强制或者变相强制民营经济组织参加评比、达标、表彰、培训、考核、考试以及类似活动的，由有关行业主管部门责令改正，
责令事项核对
-/
def check_74a02a9f1691_40 : Rule := ⟨"违反本条例第三十七条规定，行业协会、商会等社会组织和社会服务机构没有法律、法规依据，强制或者变相强制民营经济组织参加评比、达标、表彰、培训、考核、考试以及类似活动的", "有关行业主管部门", "", .unmarked, "改正"⟩
theorem rule_74a02a9f1691_40 (e : Evidence) :
    review check_74a02a9f1691_40 e = .matched ↔ matched check_74a02a9f1691_40 e :=
  matched_iff check_74a02a9f1691_40 e
example : tests check_74a02a9f1691_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十七条（节选）　医疗机构及其医务人员违反本规定第四十四条规定，未经法定监护人同意，对未成年人实施医疗美容项目的，或者未向未成年人及其法定监护人书面告知相关事项的，由卫生行政管理部门责令改正；
责令事项核对
-/
def check_d166b0c88325_57 : Rule := ⟨"医疗机构及其医务人员违反本规定第四十四条规定，未经法定监护人同意，对未成年人实施医疗美容项目的，或者未向未成年人及其法定监护人书面告知相关事项的", "卫生行政管理部门", "", .unmarked, "改正"⟩
theorem rule_d166b0c88325_57 (e : Evidence) :
    review check_d166b0c88325_57 e = .matched ↔ matched check_d166b0c88325_57 e :=
  matched_iff check_d166b0c88325_57 e
example : tests check_d166b0c88325_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十五条（节选）　违反本规定第十条规定，机动车的所有人、使用人拆除、闲置、擅自更改在用机动车排气污染控制装置的，由环境保护行政主管部门责令改正，
责令事项核对
-/
def check_a1515c96c81a_25 : Rule := ⟨"违反本规定第十条规定，机动车的所有人、使用人拆除、闲置、擅自更改在用机动车排气污染控制装置的", "环境保护行政主管部门", "", .unmarked, "改正"⟩
theorem rule_a1515c96c81a_25 (e : Evidence) :
    review check_a1515c96c81a_25 e = .matched ↔ matched check_a1515c96c81a_25 e :=
  matched_iff check_a1515c96c81a_25 e
example : tests check_a1515c96c81a_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十九条（节选）　违反本规定第二十条第二款规定，从事机动车排气污染检测的机构违反有关法律、法规和技术规范的规定进行机动车排气污染检测的，由环境保护行政主管部门责令停止违法行为，
责令事项核对
-/
def check_a1515c96c81a_29 : Rule := ⟨"违反本规定第二十条第二款规定，从事机动车排气污染检测的机构违反有关法律、法规和技术规范的规定进行机动车排气污染检测的", "环境保护行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_a1515c96c81a_29 (e : Evidence) :
    review check_a1515c96c81a_29 e = .matched ↔ matched check_a1515c96c81a_29 e :=
  matched_iff check_a1515c96c81a_29 e
example : tests check_a1515c96c81a_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第五十五条（节选）　用人单位克扣或者拖欠残疾职工工资、不按时足额缴纳残疾人社会保险费用的，由区以上劳动保障行政管理部门责令限期改正；
限期指令核对
-/
def check_44d37c6babfb_55 : Rule := ⟨"用人单位克扣或者拖欠残疾职工工资、不按时足额缴纳残疾人社会保险费用的", "区以上劳动保障行政管理部门", "", .deadline, "改正"⟩
theorem rule_44d37c6babfb_55 (e : Evidence) :
    review check_44d37c6babfb_55 e = .matched ↔ matched check_44d37c6babfb_55 e :=
  matched_iff check_44d37c6babfb_55 e
example : tests check_44d37c6babfb_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十八条（节选）　应当建立单位专职消防队的单位未依法建立的，由消防救援机构责令限期改正。
限期指令核对
-/
def check_6ed59a425910_28 : Rule := ⟨"应当建立单位专职消防队的单位未依法建立的", "消防救援机构", "", .deadline, "改正"⟩
theorem rule_6ed59a425910_28 (e : Evidence) :
    review check_6ed59a425910_28 e = .matched ↔ matched check_6ed59a425910_28 e :=
  matched_iff check_6ed59a425910_28 e
example : tests check_6ed59a425910_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第六十一条（节选）　违反本条例第四十八条第一款规定，生态环境监测机构未按照有关规定和标准开展生态环境监测活动的，由生态环境主管部门责令停止违法行为，
责令事项核对
-/
def check_369481497de3_61 : Rule := ⟨"违反本条例第四十八条第一款规定，生态环境监测机构未按照有关规定和标准开展生态环境监测活动的", "生态环境主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_369481497de3_61 (e : Evidence) :
    review check_369481497de3_61 e = .matched ↔ matched check_369481497de3_61 e :=
  matched_iff check_369481497de3_61 e
example : tests check_369481497de3_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
