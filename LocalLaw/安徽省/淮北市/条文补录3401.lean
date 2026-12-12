import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第四十三条（节选）　违反本条例规定，市、县（区）住房和城乡建设主管部门、街道办事处、镇人民政府或者其他有关部门及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_edf1389b5a53_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，市、县（区）住房和城乡建设主管部门、街道办事处、镇人民政府或者其他有关部门及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_edf1389b5a53_43 (e : Evidence) :
    review check_edf1389b5a53_43 e = .matched ↔ supported check_edf1389b5a53_43 e :=
  matched_iff check_edf1389b5a53_43 e
example : tests check_edf1389b5a53_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第三十七条（节选）　负有城镇排水管理工作职责的单位及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_2a9b5e9f7e0f_37 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有城镇排水管理工作职责的单位及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_2a9b5e9f7e0f_37 (e : Evidence) :
    review check_2a9b5e9f7e0f_37 e = .matched ↔ supported check_2a9b5e9f7e0f_37 e :=
  matched_iff check_2a9b5e9f7e0f_37 e
example : tests check_2a9b5e9f7e0f_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第三十三条（节选）　违反本条例规定，负有居家养老服务监督管理职责的单位及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_3ac151d1dd43_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，负有居家养老服务监督管理职责的单位及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_3ac151d1dd43_33 (e : Evidence) :
    review check_3ac151d1dd43_33 e = .matched ↔ supported check_3ac151d1dd43_33 e :=
  matched_iff check_3ac151d1dd43_33 e
example : tests check_3ac151d1dd43_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十七条（节选）　违反本条例规定，负有建筑装饰装修管理职责的单位及其工作人员在工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_0ce9a52758d8_27 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，负有建筑装饰装修管理职责的单位及其工作人员在工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_0ce9a52758d8_27 (e : Evidence) :
    review check_0ce9a52758d8_27 e = .matched ↔ supported check_0ce9a52758d8_27 e :=
  matched_iff check_0ce9a52758d8_27 e
example : tests check_0ce9a52758d8_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第四十三条（节选）　各级人民政府、行政主管部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任：（一）未按规定履行绿化规划、建设和管理责任；（二）擅自改变绿地范围控制线和永久保护绿地使用性质；（三）违法审批、违法处罚或者违法采取强制措施；（四）不依法行使职权，包庇、纵容绿化违法行为；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_846c0842bf23_43 : Rule := ⟨"各级人民政府、行政主管部门的工作人员违反本条例规定，", "由其所在单位或者上级主管部门给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "未按规定履行绿化规划、建设和管理责任", ["擅自改变绿地范围控制线和永久保护绿地使用性质", "违法审批、违法处罚或者违法采取强制措施", "不依法行使职权，包庇、纵容绿化违法行为", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_846c0842bf23_43 (e : Evidence) :
    review check_846c0842bf23_43 e = .matched ↔ supported check_846c0842bf23_43 e :=
  matched_iff check_846c0842bf23_43 e
example : tests check_846c0842bf23_43 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第二十四条（节选）　违反本条例规定，负有非机动车管理职责的单位及其工作人员在工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_b6fb4ffae0f5_24 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，负有非机动车管理职责的单位及其工作人员在工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_b6fb4ffae0f5_24 (e : Evidence) :
    review check_b6fb4ffae0f5_24 e = .matched ↔ supported check_b6fb4ffae0f5_24 e :=
  matched_iff check_b6fb4ffae0f5_24 e
example : tests check_b6fb4ffae0f5_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
