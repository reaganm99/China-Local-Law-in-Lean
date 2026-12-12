import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第二十一条（节选）　各级人民政府、有关部门及其工作人员在九华黄精产业发展工作中有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_0d26eba84595_21 : Rule := ⟨"", "由有权机关对负有责任的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "负有责任的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、有关部门及其工作人员在九华黄精产业发展工作中有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_0d26eba84595_21 (e : Evidence) :
    review check_0d26eba84595_21 e = .matched ↔ supported check_0d26eba84595_21 e :=
  matched_iff check_0d26eba84595_21 e
example : tests check_0d26eba84595_21 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第五十五条（节选）　市、县、区、乡镇人民政府、街道办事处、住房和城乡建设主管部门以及其他有关部门及其工作人员在住宅小区物业管理工作中，有滥用职权、玩忽职守、徇私舞弊等行为的，依法给予处分。
履职行为处分核对
-/
def check_d5f2004d02a6_55 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县、区、乡镇人民政府、街道办事处、住房和城乡建设主管部门以及其他有关部门及其工作人员在住宅小区物业管理工作中，有滥用职权、玩忽职守、徇私舞弊等行为的", []⟩
theorem rule_d5f2004d02a6_55 (e : Evidence) :
    review check_d5f2004d02a6_55 e = .matched ↔ supported check_d5f2004d02a6_55 e :=
  matched_iff check_d5f2004d02a6_55 e
example : tests check_d5f2004d02a6_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第二十五条（节选）　有关部门及其工作人员在住宅电梯安全管理工作中有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对负有责任的主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_2f5904455293_25 : Rule := ⟨"", "由有权机关对负有责任的主管人员和直接责任人员依法给予处分", some "有权机关", some "负有责任的主管人员和直接责任人员", .discipline,
    "有关部门及其工作人员在住宅电梯安全管理工作中有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_2f5904455293_25 (e : Evidence) :
    review check_2f5904455293_25 e = .matched ↔ supported check_2f5904455293_25 e :=
  matched_iff check_2f5904455293_25 e
example : tests check_2f5904455293_25 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第二十五条（节选）　各级人民政府、有关部门及其工作人员在农村供水工程建设和管理工作中有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对负有责任的主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6ff258f3d1be_25 : Rule := ⟨"", "由有权机关对负有责任的主管人员和直接责任人员依法给予处分", some "有权机关", some "负有责任的主管人员和直接责任人员", .discipline,
    "各级人民政府、有关部门及其工作人员在农村供水工程建设和管理工作中有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_6ff258f3d1be_25 (e : Evidence) :
    review check_6ff258f3d1be_25 e = .matched ↔ supported check_6ff258f3d1be_25 e :=
  matched_iff check_6ff258f3d1be_25 e
example : tests check_6ff258f3d1be_25 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第三十八条（节选）　市、县、区、乡镇人民政府、农业农村主管部门和其他有关部门及其工作人员在农村村民住房建设管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_ae117bee136b_38 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县、区、乡镇人民政府、农业农村主管部门和其他有关部门及其工作人员在农村村民住房建设管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ae117bee136b_38 (e : Evidence) :
    review check_ae117bee136b_38 e = .matched ↔ supported check_ae117bee136b_38 e :=
  matched_iff check_ae117bee136b_38 e
example : tests check_ae117bee136b_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三十七条（节选）　违反本条例规定，负有居家养老服务管理、监督职责的单位及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_a25ae08e6792_37 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，负有居家养老服务管理、监督职责的单位及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a25ae08e6792_37 (e : Evidence) :
    review check_a25ae08e6792_37 e = .matched ↔ supported check_a25ae08e6792_37 e :=
  matched_iff check_a25ae08e6792_37 e
example : tests check_a25ae08e6792_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第三十一条（节选）　违反本条例规定，有关单位及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_13d2d2e04aa2_31 : Rule := ⟨"", "由有权机关对负有责任的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "负有责任的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，有关单位及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_13d2d2e04aa2_31 (e : Evidence) :
    review check_13d2d2e04aa2_31 e = .matched ↔ supported check_13d2d2e04aa2_31 e :=
  matched_iff check_13d2d2e04aa2_31 e
example : tests check_13d2d2e04aa2_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第二十一条（节选）　市、县、区、乡镇人民政府、街道办事处、林业行政主管部门、林检机构和其他有关部门及其工作人员在松材线虫病防治工作中，有滥用职权、玩忽职守、徇私舞弊等行为的，依法给予处分。
履职行为处分核对
-/
def check_18ad8f5e61a1_21 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县、区、乡镇人民政府、街道办事处、林业行政主管部门、林检机构和其他有关部门及其工作人员在松材线虫病防治工作中，有滥用职权、玩忽职守、徇私舞弊等行为的", []⟩
theorem rule_18ad8f5e61a1_21 (e : Evidence) :
    review check_18ad8f5e61a1_21 e = .matched ↔ supported check_18ad8f5e61a1_21 e :=
  matched_iff check_18ad8f5e61a1_21 e
example : tests check_18ad8f5e61a1_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第三十二条（节选）　行政管理部门及其工作人员违反本条例规定，在海绵城市建设和管理中有滥用职权、玩忽职守、徇私舞弊等行为的，由有权机关依法对负有责任的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_6f9b970f7a58_32 : Rule := ⟨"", "由有权机关依法对负有责任的主管人员和其他直接责任人员给予处分", some "有权机关", some "负有责任的主管人员和其他直接责任人员", .discipline,
    "行政管理部门及其工作人员违反本条例规定，在海绵城市建设和管理中有滥用职权、玩忽职守、徇私舞弊等行为的", []⟩
theorem rule_6f9b970f7a58_32 (e : Evidence) :
    review check_6f9b970f7a58_32 e = .matched ↔ supported check_6f9b970f7a58_32 e :=
  matched_iff check_6f9b970f7a58_32 e
example : tests check_6f9b970f7a58_32 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
