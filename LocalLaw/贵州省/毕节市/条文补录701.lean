import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第十一条（节选）　各级人民政府应当建立惠企政策兑现跟踪机制，定期检查惠企政策兑现情况，督促责任部门及时兑现合法合规的政策承诺，协调处理惠企政策兑现问题。
各级职责
-/
def check_ec73b1adfc24_11 : Rule := ⟨.localLevels, "各级人民政府", "建立惠企政策兑现跟踪机制，定期检查惠企政策兑现情况，督促责任部门及时兑现合法合规的政策承诺，协调处理惠企政策兑现问题", false⟩
theorem rule_ec73b1adfc24_11 (xs : List Entry) :
    review check_ec73b1adfc24_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec73b1adfc24_11 x :=
  witness _ _
example : tests check_ec73b1adfc24_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第二十三条（节选）　县级以上人民政府应当完善乡、村级公共服务体系，推动政务服务资源向乡、村和园区延伸，为市场主体就近办理政务服务事项提供便利。
县级以上职责
-/
def check_ec73b1adfc24_23 : Rule := ⟨.countyUp, "县级以上人民政府", "完善乡、村级公共服务体系，推动政务服务资源向乡、村和园区延伸，为市场主体就近办理政务服务事项提供便利", false⟩
theorem rule_ec73b1adfc24_23 (xs : List Entry) :
    review check_ec73b1adfc24_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec73b1adfc24_23 x :=
  witness _ _
example : tests check_ec73b1adfc24_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第三十一条（节选）　县级以上人民政府城市园林绿化主管部门应当会同有关部门加强对园林绿化企业及其从业人员的监督管理，建立城市园林绿化市场主体信用评价体系，定期对养护项目进行绩效评价，作为选择养护单位的重要依据，并向社会公布有关信息。
县级以上职责
-/
def check_5ffff0f50957_31 : Rule := ⟨.countyUp, "县级以上人民政府城市园林绿化主管部门", "会同有关部门加强对园林绿化企业及其从业人员的监督管理，建立城市园林绿化市场主体信用评价体系，定期对养护项目进行绩效评价，作为选择养护单位的重要依据，并向社会公布有关信息", false⟩
theorem rule_5ffff0f50957_31 (xs : List Entry) :
    review check_5ffff0f50957_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ffff0f50957_31 x :=
  witness _ _
example : tests check_5ffff0f50957_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第六条（节选）　村（居）民委员会应当建立健全人民调解委员会，畅通和规范群众诉求表达、利益协调、权益保障通道。
村居委员会职责
-/
def check_8818c79ee13a_6 : Rule := ⟨.committees, "村（居）民委员会", "建立健全人民调解委员会，畅通和规范群众诉求表达、利益协调、权益保障通道", false⟩
theorem rule_8818c79ee13a_6 (xs : List Entry) :
    review check_8818c79ee13a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8818c79ee13a_6 x :=
  witness _ _
example : tests check_8818c79ee13a_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照县（区）精神文明建设委员会的统筹部署，做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_4000e221409e_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（区）精神文明建设委员会的统筹部署，做好本辖区的文明行为促进工作", false⟩
theorem rule_4000e221409e_7 (xs : List Entry) :
    review check_4000e221409e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4000e221409e_7 x :=
  witness _ _
example : tests check_4000e221409e_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当建设公共卫生厕所。
乡镇和街道职责
-/
def check_4000e221409e_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建设公共卫生厕所", false⟩
theorem rule_4000e221409e_34 (xs : List Entry) :
    review check_4000e221409e_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4000e221409e_34 x :=
  witness _ _
example : tests check_4000e221409e_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第二十一条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施的警示标识标牌。
普遍禁止
-/
def check_fa3347508eea_21 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施的警示标识标牌", true⟩
theorem rule_fa3347508eea_21 (xs : List Entry) :
    review check_fa3347508eea_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa3347508eea_21 x :=
  witness _ _
example : tests check_fa3347508eea_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第二十七条（节选）　县级以上人民政府住房城乡建设、水务等部门应当按照职责分工对海绵城市设施的运营维护情况进行监督检查，监督运营维护责任人履行日常维护义务。
县级以上职责
-/
def check_fa3347508eea_27 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设、水务等部门", "按照职责分工对海绵城市设施的运营维护情况进行监督检查，监督运营维护责任人履行日常维护义务", false⟩
theorem rule_fa3347508eea_27 (xs : List Entry) :
    review check_fa3347508eea_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa3347508eea_27 x :=
  witness _ _
example : tests check_fa3347508eea_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第七条（节选）　任何单位和个人不得擅自从事餐厨垃圾经营性收运、处置活动。
普遍禁止
-/
def check_b7b60aeb3e06_7 : Rule := ⟨.publicActors, "任何单位和个人", "擅自从事餐厨垃圾经营性收运、处置活动", true⟩
theorem rule_b7b60aeb3e06_7 (xs : List Entry) :
    review check_b7b60aeb3e06_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7b60aeb3e06_7 x :=
  witness _ _
example : tests check_b7b60aeb3e06_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第四条（节选）　县级以上人民政府应当将饮用水水源保护纳入国民经济和社会发展规划，建立和完善饮用水水源保护投入机制，逐步加大饮用水水源保护投入，促进经济社会发展与饮用水水源保护相适应。
县级以上职责
-/
def check_c65d18a93cf7_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将饮用水水源保护纳入国民经济和社会发展规划，建立和完善饮用水水源保护投入机制，逐步加大饮用水水源保护投入，促进经济社会发展与饮用水水源保护相适应", false⟩
theorem rule_c65d18a93cf7_4 (xs : List Entry) :
    review check_c65d18a93cf7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c65d18a93cf7_4 x :=
  witness _ _
example : tests check_c65d18a93cf7_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第八条（节选）　各级人民政府及生态环境、水行政等相关行政主管部门应当组织开展饮用水水源保护的宣传教育，增强全社会饮用水水源保护意识，推广节水技术，推进节水型社会建设。
各级职责
-/
def check_c65d18a93cf7_8 : Rule := ⟨.localLevels, "各级人民政府及生态环境、水行政等相关行政主管部门", "组织开展饮用水水源保护的宣传教育，增强全社会饮用水水源保护意识，推广节水技术，推进节水型社会建设", false⟩
theorem rule_c65d18a93cf7_8 (xs : List Entry) :
    review check_c65d18a93cf7_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c65d18a93cf7_8 x :=
  witness _ _
example : tests check_c65d18a93cf7_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第十条（节选）　县级以上人民政府水行政主管部门应当按照优先保障城乡居民生活用水的原则，将水质良好、水量稳定、承担供水职能的水源纳入饮用水水源地保护名录。
县级以上职责
-/
def check_c65d18a93cf7_10 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "按照优先保障城乡居民生活用水的原则，将水质良好、水量稳定、承担供水职能的水源纳入饮用水水源地保护名录", false⟩
theorem rule_c65d18a93cf7_10 (xs : List Entry) :
    review check_c65d18a93cf7_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c65d18a93cf7_10 x :=
  witness _ _
example : tests check_c65d18a93cf7_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第二十六条（节选）　各级人民政府及环境保护、水行政、住房与城乡建设、城市管理等相关部门应当加强饮用水水源保护区城乡环境综合整治，逐步完善生活污水、生活垃圾处理设施，实现农村生活污水、生活垃圾集中处理，防止污染饮用水水源。
各级职责
-/
def check_c65d18a93cf7_26 : Rule := ⟨.localLevels, "各级人民政府及环境保护、水行政、住房与城乡建设、城市管理等相关部门", "加强饮用水水源保护区城乡环境综合整治，逐步完善生活污水、生活垃圾处理设施，实现农村生活污水、生活垃圾集中处理，防止污染饮用水水源", false⟩
theorem rule_c65d18a93cf7_26 (xs : List Entry) :
    review check_c65d18a93cf7_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c65d18a93cf7_26 x :=
  witness _ _
example : tests check_c65d18a93cf7_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第二十七条（节选）　各级人民政府及农业农村、林业、环境保护、水行政等部门应当建立农业农村面源污染防治工作机制，保护和改善饮用水水源的生态环境。
各级职责
-/
def check_c65d18a93cf7_27 : Rule := ⟨.localLevels, "各级人民政府及农业农村、林业、环境保护、水行政等部门", "建立农业农村面源污染防治工作机制，保护和改善饮用水水源的生态环境", false⟩
theorem rule_c65d18a93cf7_27 (xs : List Entry) :
    review check_c65d18a93cf7_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c65d18a93cf7_27 x :=
  witness _ _
example : tests check_c65d18a93cf7_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
