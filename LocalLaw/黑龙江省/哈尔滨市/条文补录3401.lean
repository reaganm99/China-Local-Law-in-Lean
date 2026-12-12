import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第六十五条（节选）　违反本条例规定，市、区县（市）人民政府及其有关部门的工作人员，未履行监督管理职责，发现违法行为不予查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_826390397154_65 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "违反本条例规定，市、区县（市）人民政府及其有关部门的工作人员，未履行监督管理职责，发现违法行为不予查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_826390397154_65 (e : Evidence) :
    review check_826390397154_65 e = .matched ↔ supported check_826390397154_65 e :=
  matched_iff check_826390397154_65 e
example : tests check_826390397154_65 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第三十三条（节选）　城市排水主管部门和其他有关部门工作人员未依法履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_36aa82c3d685_33 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "城市排水主管部门和其他有关部门工作人员未依法履行职责的", []⟩
theorem rule_36aa82c3d685_33 (e : Evidence) :
    review check_36aa82c3d685_33 e = .matched ↔ supported check_36aa82c3d685_33 e :=
  matched_iff check_36aa82c3d685_33 e
example : tests check_36aa82c3d685_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第五十八条（节选）　城市绿化主管部门以及其他有关行政管理部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分。
履职行为行政处分核对
-/
def check_89070957948b_58 : Rule := ⟨"", "由其所在单位或者上级主管机关给予行政处分", some "其所在单位或者上级主管机关", none, .administrative,
    "城市绿化主管部门以及其他有关行政管理部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_89070957948b_58 (e : Evidence) :
    review check_89070957948b_58 e = .matched ↔ supported check_89070957948b_58 e :=
  matched_iff check_89070957948b_58 e
example : tests check_89070957948b_58 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第三十四条（节选）　国家机关及其工作人员未依法履行职责，对侵害妇女合法权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的，由上级机关或者其所在单位依法对直接负责的主管人员和其他责任人员给予行政处分。
履职行为行政处分核对
-/
def check_7cb2c352e524_34 : Rule := ⟨"", "由上级机关或者其所在单位依法对直接负责的主管人员和其他责任人员给予行政处分", some "上级机关或者其所在单位", some "直接负责的主管人员和其他责任人员", .administrative,
    "国家机关及其工作人员未依法履行职责，对侵害妇女合法权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的", []⟩
theorem rule_7cb2c352e524_34 (e : Evidence) :
    review check_7cb2c352e524_34 e = .matched ↔ supported check_7cb2c352e524_34 e :=
  matched_iff check_7cb2c352e524_34 e
example : tests check_7cb2c352e524_34 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第二十二条（节选）　有关单位及其工作人员在居家养老服务设施相关工作中不履行或者违法履行职责的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4e8c88a4fc02_22 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关单位及其工作人员在居家养老服务设施相关工作中不履行或者违法履行职责的", []⟩
theorem rule_4e8c88a4fc02_22 (e : Evidence) :
    review check_4e8c88a4fc02_22 e = .matched ↔ supported check_4e8c88a4fc02_22 e :=
  matched_iff check_4e8c88a4fc02_22 e
example : tests check_4e8c88a4fc02_22 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十七条（节选）　物业行政主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门的工作人员违反本规定，不依法履行职责的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_335e4d9a679b_17 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "物业行政主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门的工作人员违反本规定，不依法履行职责的", []⟩
theorem rule_335e4d9a679b_17 (e : Evidence) :
    review check_335e4d9a679b_17 e = .matched ↔ supported check_335e4d9a679b_17 e :=
  matched_iff check_335e4d9a679b_17 e
example : tests check_335e4d9a679b_17 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第三十四条（节选）　有关部门怠于履行职责或者滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_0f638236db51_34 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关部门怠于履行职责或者滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_0f638236db51_34 (e : Evidence) :
    review check_0f638236db51_34 e = .matched ↔ supported check_0f638236db51_34 e :=
  matched_iff check_0f638236db51_34 e
example : tests check_0f638236db51_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
