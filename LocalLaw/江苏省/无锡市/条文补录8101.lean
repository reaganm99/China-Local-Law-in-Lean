import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第六条（节选）　市、县级市、区人民政府教育督导机构应当对本行政区域内义务教育均衡发展的情况进行监督、检查、评估和指导，
对字限定与同案行为核对
-/
def check_823bd5d3c5d8_6 : Rule :=
  ⟨"市、县级市、区人民政府教育督导机构", false, .regarding, "本行政区域内义务教育均衡发展的情况", "进行", "监督、检查、评估和指导"⟩
theorem rule_823bd5d3c5d8_6 (e : Evidence) :
    review check_823bd5d3c5d8_6 e = .matched ↔ confirmed check_823bd5d3c5d8_6 e :=
  matched_iff check_823bd5d3c5d8_6 e
example : tests check_823bd5d3c5d8_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第四十一条（节选）　各类产权交易市场和非上市企业股权托管登记中心，应当为中小企业产权交易及股权登记、托管、转让等提供指导和服务。
为字限定与同案行为核对
-/
def check_f3e718aa6b43_41 : Rule :=
  ⟨"各类产权交易市场和非上市企业股权托管登记中心，", false, .forParty, "中小企业产权交易及股权登记、托管、转让等", "提供", "指导和服务"⟩
theorem rule_f3e718aa6b43_41 (e : Evidence) :
    review check_f3e718aa6b43_41 e = .matched ↔ confirmed check_f3e718aa6b43_41 e :=
  matched_iff check_f3e718aa6b43_41 e
example : tests check_f3e718aa6b43_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十一条（节选）　建设单位应当对高架公路和桥梁下部陆地空间同步采取绿化、防护等措施。
对字限定与同案行为核对
-/
def check_583625fa1c80_21 : Rule :=
  ⟨"建设单位", false, .regarding, "高架公路和桥梁下部陆地空间同步", "采取", "绿化、防护等措施"⟩
theorem rule_583625fa1c80_21 (e : Evidence) :
    review check_583625fa1c80_21 e = .matched ↔ confirmed check_583625fa1c80_21 e :=
  matched_iff check_583625fa1c80_21 e
example : tests check_583625fa1c80_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_277a9dd402aa_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_277a9dd402aa_9 (e : Evidence) :
    review check_277a9dd402aa_9 e = .matched ↔ confirmed check_277a9dd402aa_9 e :=
  matched_iff check_277a9dd402aa_9 e
example : tests check_277a9dd402aa_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第二十条（节选）　城市绿化行政主管部门应当对本条第一款第二项至第四项的绿化管理和保护进行指导、检查和监督。
对字限定与同案行为核对
-/
def check_de93a6ce8d7a_20 : Rule :=
  ⟨"城市绿化行政主管部门", false, .regarding, "本条第一款第二项至第四项的绿化管理和保护", "进行", "指导、检查和监督"⟩
theorem rule_de93a6ce8d7a_20 (e : Evidence) :
    review check_de93a6ce8d7a_20 e = .matched ↔ confirmed check_de93a6ce8d7a_20 e :=
  matched_iff check_de93a6ce8d7a_20 e
example : tests check_de93a6ce8d7a_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第十三条（节选）　建设单位承担建设工程质量首要责任，应当对建设工程各阶段实施质量管理，
对字限定与同案行为核对
-/
def check_baea46f1855e_13 : Rule :=
  ⟨"建设单位承担建设工程质量首要责任，", false, .regarding, "建设工程各阶段", "实施", "质量管理"⟩
theorem rule_baea46f1855e_13 (e : Evidence) :
    review check_baea46f1855e_13 e = .matched ↔ confirmed check_baea46f1855e_13 e :=
  matched_iff check_baea46f1855e_13 e
example : tests check_baea46f1855e_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第十九条（节选）　变更后的执行地社区戒毒康复工作机构应当与社区戒毒康复人员重新签订社区戒毒康复协议，
与字限定与同案行为核对
-/
def check_53e35a4c877b_19 : Rule :=
  ⟨"变更后的执行地社区戒毒康复工作机构", false, .withParty, "社区戒毒康复人员重新", "签订", "社区戒毒康复协议"⟩
theorem rule_53e35a4c877b_19 (e : Evidence) :
    review check_53e35a4c877b_19 e = .matched ↔ confirmed check_53e35a4c877b_19 e :=
  matched_iff check_53e35a4c877b_19 e
example : tests check_53e35a4c877b_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
