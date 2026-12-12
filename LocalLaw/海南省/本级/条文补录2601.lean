import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第四十三条（节选）　违反本条例第二十八条规定擅自砍伐树木的，由市、县、自治县人民政府园林绿化主管部门责令停止侵害，
责令事项核对
-/
def check_aeadc4615c3a_43 : Rule := ⟨"违反本条例第二十八条规定擅自砍伐树木的", "市、县、自治县人民政府园林绿化主管部门", "", .unmarked, "停止侵害"⟩
theorem rule_aeadc4615c3a_43 (e : Evidence) :
    review check_aeadc4615c3a_43 e = .matched ↔ matched check_aeadc4615c3a_43 e :=
  matched_iff check_aeadc4615c3a_43 e
example : tests check_aeadc4615c3a_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十五条（节选）　社会公共文化体育设施管理者违反本办法规定未向学生免费或者优惠开放的，由所在地人民政府文化体育行政部门责令改正；
责令事项核对
-/
def check_ad1ec645f7f7_55 : Rule := ⟨"社会公共文化体育设施管理者违反本办法规定未向学生免费或者优惠开放的", "所在地人民政府文化体育行政部门", "", .unmarked, "改正"⟩
theorem rule_ad1ec645f7f7_55 (e : Evidence) :
    review check_ad1ec645f7f7_55 e = .matched ↔ matched check_ad1ec645f7f7_55 e :=
  matched_iff check_ad1ec645f7f7_55 e
example : tests check_ad1ec645f7f7_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第三十六条（节选）　人民调解委员会违反人民调解工作有关规定的，由设立单位责令改正。
责令事项核对
-/
def check_78e0ec4873ab_36 : Rule := ⟨"人民调解委员会违反人民调解工作有关规定的", "设立单位", "", .unmarked, "改正"⟩
theorem rule_78e0ec4873ab_36 (e : Evidence) :
    review check_78e0ec4873ab_36 e = .matched ↔ matched check_78e0ec4873ab_36 e :=
  matched_iff check_78e0ec4873ab_36 e
example : tests check_78e0ec4873ab_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第三十四条（节选）　违反本办法规定，省人民政府有关部门，市、县、自治县人民政府及其有关部门，未落实促进就业政策、安排就业专项资金、建立公共就业服务体系、开展职业教育培训和就业援助工作的，由其上一级行政机关责令限期改正，
限期指令核对
-/
def check_b63f335a2243_34 : Rule := ⟨"违反本办法规定，省人民政府有关部门，市、县、自治县人民政府及其有关部门，未落实促进就业政策、安排就业专项资金、建立公共就业服务体系、开展职业教育培训和就业援助工作的", "其上一级行政机关", "", .deadline, "改正"⟩
theorem rule_b63f335a2243_34 (e : Evidence) :
    review check_b63f335a2243_34 e = .matched ↔ matched check_b63f335a2243_34 e :=
  matched_iff check_b63f335a2243_34 e
example : tests check_b63f335a2243_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十四条（节选）　托育机构、幼儿园违反本办法规定，聘用未取得健康证明书的人员从事保教、保育工作和炊事员工作，或者录取未经健康检查或者经健康检查不宜入托、入园的儿童入托、入园的，由县级以上卫生健康主管部门责令限期改正；
限期指令核对
-/
def check_f3c812443516_24 : Rule := ⟨"托育机构、幼儿园违反本办法规定，聘用未取得健康证明书的人员从事保教、保育工作和炊事员工作，或者录取未经健康检查或者经健康检查不宜入托、入园的儿童入托、入园的", "县级以上卫生健康主管部门", "", .deadline, "改正"⟩
theorem rule_f3c812443516_24 (e : Evidence) :
    review check_f3c812443516_24 e = .matched ↔ matched check_f3c812443516_24 e :=
  matched_iff check_f3c812443516_24 e
example : tests check_f3c812443516_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第四十三条（节选）　违反本规定第二十一条第三款、第四款规定，旅游景区超过核定最大承载量接待旅游者，未按照规定公告或者未向所在地市、县、自治县人民政府报告，未及时采取疏导、分流等措施的，由县级以上人民政府景区主管部门责令改正，
责令事项核对
-/
def check_1b2cdf90fd3b_43 : Rule := ⟨"违反本规定第二十一条第三款、第四款规定，旅游景区超过核定最大承载量接待旅游者，未按照规定公告或者未向所在地市、县、自治县人民政府报告，未及时采取疏导、分流等措施的", "县级以上人民政府景区主管部门", "", .unmarked, "改正"⟩
theorem rule_1b2cdf90fd3b_43 (e : Evidence) :
    review check_1b2cdf90fd3b_43 e = .matched ↔ matched check_1b2cdf90fd3b_43 e :=
  matched_iff check_1b2cdf90fd3b_43 e
example : tests check_1b2cdf90fd3b_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十七条（节选）　违反本条例第九条第一款规定，新建、改建、扩建的道路、公共建筑、公共交通设施、居住区等以及城镇的居住建筑不符合无障碍设施工程建设标准的，由住房和城乡建设部门责令限期改正；
限期指令核对
-/
def check_a5a87b670d7f_27 : Rule := ⟨"违反本条例第九条第一款规定，新建、改建、扩建的道路、公共建筑、公共交通设施、居住区等以及城镇的居住建筑不符合无障碍设施工程建设标准的", "住房和城乡建设部门", "", .deadline, "改正"⟩
theorem rule_a5a87b670d7f_27 (e : Evidence) :
    review check_a5a87b670d7f_27 e = .matched ↔ matched check_a5a87b670d7f_27 e :=
  matched_iff check_a5a87b670d7f_27 e
example : tests check_a5a87b670d7f_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第十七条（节选）　违反本规定第八条规定，以临时更换、篡改、屏蔽、伪造机动车排放控制系统等弄虚作假的方式通过机动车排放检验或者破坏、拆除、篡改、屏蔽、伪造机动车排放控制系统的，由县级以上人民政府生态环境主管部门责令改正，
责令事项核对
-/
def check_020c32d3a2f5_17 : Rule := ⟨"违反本规定第八条规定，以临时更换、篡改、屏蔽、伪造机动车排放控制系统等弄虚作假的方式通过机动车排放检验或者破坏、拆除、篡改、屏蔽、伪造机动车排放控制系统的", "县级以上人民政府生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_020c32d3a2f5_17 (e : Evidence) :
    review check_020c32d3a2f5_17 e = .matched ↔ matched check_020c32d3a2f5_17 e :=
  matched_iff check_020c32d3a2f5_17 e
example : tests check_020c32d3a2f5_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第二十一条（节选）　违反本规定第十五条第三项规定，机动车排放污染维修治理企业未与交通运输主管部门联网，或者未报送机动车排放维修治理信息的，由县级以上人民政府交通运输主管部门责令改正；
责令事项核对
-/
def check_020c32d3a2f5_21 : Rule := ⟨"违反本规定第十五条第三项规定，机动车排放污染维修治理企业未与交通运输主管部门联网，或者未报送机动车排放维修治理信息的", "县级以上人民政府交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_020c32d3a2f5_21 (e : Evidence) :
    review check_020c32d3a2f5_21 e = .matched ↔ matched check_020c32d3a2f5_21 e :=
  matched_iff check_020c32d3a2f5_21 e
example : tests check_020c32d3a2f5_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第三十八条（节选）　违反本规定第十二条第二款、第三款规定，在松涛水库饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目，或者在松涛水库饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的，由县级以上人民政府环境保护主管部门责令停止违法行为，
责令事项核对
-/
def check_112288aac7f6_38 : Rule := ⟨"违反本规定第十二条第二款、第三款规定，在松涛水库饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目，或者在松涛水库饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的", "县级以上人民政府环境保护主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_112288aac7f6_38 (e : Evidence) :
    review check_112288aac7f6_38 e = .matched ↔ matched check_112288aac7f6_38 e :=
  matched_iff check_112288aac7f6_38 e
example : tests check_112288aac7f6_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第二十二条（节选）　校外托管机构违反本规定第十三条的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_07ca87ca45ce_22 : Rule := ⟨"校外托管机构违反本规定第十三条的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_07ca87ca45ce_22 (e : Evidence) :
    review check_07ca87ca45ce_22 e = .matched ↔ matched check_07ca87ca45ce_22 e :=
  matched_iff check_07ca87ca45ce_22 e
example : tests check_07ca87ca45ce_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第四十一条（节选）　违反本条例第二十三条规定，在海底电缆保护区内进行抛锚、拖锚，危及海底电缆安全的，由县级以上人民政府发展改革部门责令改正；
责令事项核对
-/
def check_b939f600d908_41 : Rule := ⟨"违反本条例第二十三条规定，在海底电缆保护区内进行抛锚、拖锚，危及海底电缆安全的", "县级以上人民政府发展改革部门", "", .unmarked, "改正"⟩
theorem rule_b939f600d908_41 (e : Evidence) :
    review check_b939f600d908_41 e = .matched ↔ matched check_b939f600d908_41 e :=
  matched_iff check_b939f600d908_41 e
example : tests check_b939f600d908_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第四十五条（节选）　违反本条例，船舶污染物接收、转运、处置单位未按照规定使用联单的，或者联单填报不符合要求的，由依照本条例行使监督管理权的部门责令改正，
责令事项核对
-/
def check_3ea86ae5dc84_45 : Rule := ⟨"违反本条例，船舶污染物接收、转运、处置单位未按照规定使用联单的，或者联单填报不符合要求的", "依照本条例行使监督管理权的部门", "", .unmarked, "改正"⟩
theorem rule_3ea86ae5dc84_45 (e : Evidence) :
    review check_3ea86ae5dc84_45 e = .matched ↔ matched check_3ea86ae5dc84_45 e :=
  matched_iff check_3ea86ae5dc84_45 e
example : tests check_3ea86ae5dc84_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
