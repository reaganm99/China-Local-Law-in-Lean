import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第三十二条（节选）　单位和个人违反本条例第十五条第一款规定擅自改装、拆除或者迁移城乡供水设施的，由市、县、自治县人民政府水行政主管部门责令停止危害行为，
责令停止事项核对
-/
def check_f50b929bac03_32 : Rule :=
  ⟨"单位和个人违反本条例第十五条第一款规定擅自改装、拆除或者迁移城乡供水设施的", "市、县、自治县人民政府水行政主管部门", "停止危害行为", .unspecified⟩
theorem rule_f50b929bac03_32 (e : Evidence) :
    review check_f50b929bac03_32 e = .matched ↔ confirmed check_f50b929bac03_32 e :=
  matched_iff check_f50b929bac03_32 e
example : tests check_f50b929bac03_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第三十四条（节选）　违反本规定第十条规定的，由教育主管部门责令限期改正；
责令限期改正事项核对
-/
def check_ca28d14acef3_34 : Rule :=
  ⟨"违反本规定第十条规定的", "教育主管部门", "改正", .deadline⟩
theorem rule_ca28d14acef3_34 (e : Evidence) :
    review check_ca28d14acef3_34 e = .matched ↔ confirmed check_ca28d14acef3_34 e :=
  matched_iff check_ca28d14acef3_34 e
example : tests check_ca28d14acef3_34 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十二条（节选）　教师违反规定从事兼职或者有偿家教的，由所在学校或者县级人民政府教育行政部门责令改正，
责令改正事项核对
-/
def check_ad1ec645f7f7_52 : Rule :=
  ⟨"教师违反规定从事兼职或者有偿家教的", "所在学校或者县级人民政府教育行政部门", "改正", .unspecified⟩
theorem rule_ad1ec645f7f7_52 (e : Evidence) :
    review check_ad1ec645f7f7_52 e = .matched ↔ confirmed check_ad1ec645f7f7_52 e :=
  matched_iff check_ad1ec645f7f7_52 e
example : tests check_ad1ec645f7f7_52 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第二十一条（节选）　公共场所、建筑物及其他设施面向公众的用字，违反本办法规定的，由县级以上人民政府语言文字工作部门或者其他有关行政管理部门责令限期改正；
责令限期改正事项核对
-/
def check_93a2bf78f879_21 : Rule :=
  ⟨"公共场所、建筑物及其他设施面向公众的用字，违反本办法规定的", "县级以上人民政府语言文字工作部门或者其他有关行政管理部门", "改正", .deadline⟩
theorem rule_93a2bf78f879_21 (e : Evidence) :
    review check_93a2bf78f879_21 e = .matched ↔ confirmed check_93a2bf78f879_21 e :=
  matched_iff check_93a2bf78f879_21 e
example : tests check_93a2bf78f879_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第三十九条（节选）　学校、幼儿园及其教职员工违反本规定第十条、第十三条、第十五条、第十八条、第二十条规定的，由县级以上人民政府教育行政部门责令改正，
责令改正事项核对
-/
def check_211c1696d7b9_39 : Rule :=
  ⟨"学校、幼儿园及其教职员工违反本规定第十条、第十三条、第十五条、第十八条、第二十条规定的", "县级以上人民政府教育行政部门", "改正", .unspecified⟩
theorem rule_211c1696d7b9_39 (e : Evidence) :
    review check_211c1696d7b9_39 e = .matched ↔ confirmed check_211c1696d7b9_39 e :=
  matched_iff check_211c1696d7b9_39 e
example : tests check_211c1696d7b9_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二十六条（节选）　违反本规定第三条第二款，破坏或者移动沿海防护林保护标志的，由县级以上人民政府林业主管部门责令停止违法行为，
责令停止事项核对
-/
def check_8e65e8c1b75f_26 : Rule :=
  ⟨"违反本规定第三条第二款，破坏或者移动沿海防护林保护标志的", "县级以上人民政府林业主管部门", "停止违法行为", .unspecified⟩
theorem rule_8e65e8c1b75f_26 (e : Evidence) :
    review check_8e65e8c1b75f_26 e = .matched ↔ confirmed check_8e65e8c1b75f_26 e :=
  matched_iff check_8e65e8c1b75f_26 e
example : tests check_8e65e8c1b75f_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第四十三条（节选）　供电企业未按照国家规定的电能质量和供电服务质量标准向用户提供供电服务的，由电力监管机构责令改正，
责令改正事项核对
-/
def check_b939f600d908_43 : Rule :=
  ⟨"供电企业未按照国家规定的电能质量和供电服务质量标准向用户提供供电服务的", "电力监管机构", "改正", .unspecified⟩
theorem rule_b939f600d908_43 (e : Evidence) :
    review check_b939f600d908_43 e = .matched ↔ confirmed check_b939f600d908_43 e :=
  matched_iff check_b939f600d908_43 e
example : tests check_b939f600d908_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第三十二条（节选）　违反本条例规定，有关部门和单位不提供涉税信息或者不履行税收协助义务的，由本级人民政府、上级主管部门或者监察机关责令改正，
责令改正事项核对
-/
def check_4aad6caace83_32 : Rule :=
  ⟨"违反本条例规定，有关部门和单位不提供涉税信息或者不履行税收协助义务的", "本级人民政府、上级主管部门或者监察机关", "改正", .unspecified⟩
theorem rule_4aad6caace83_32 (e : Evidence) :
    review check_4aad6caace83_32 e = .matched ↔ confirmed check_4aad6caace83_32 e :=
  matched_iff check_4aad6caace83_32 e
example : tests check_4aad6caace83_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十九条（节选）　违反本规定，非法采伐红树林或者其他违法行为造成红树林毁坏的，由县级以上人民政府林业等主管部门或者红树林自然保护地管理机构按照职责分工责令停止违法行为，
责令停止事项核对
-/
def check_81c924884f23_19 : Rule :=
  ⟨"违反本规定，非法采伐红树林或者其他违法行为造成红树林毁坏的", "县级以上人民政府林业等主管部门或者红树林自然保护地管理机构按照职责分工", "停止违法行为", .unspecified⟩
theorem rule_81c924884f23_19 (e : Evidence) :
    review check_81c924884f23_19 e = .matched ↔ confirmed check_81c924884f23_19 e :=
  matched_iff check_81c924884f23_19 e
example : tests check_81c924884f23_19 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
