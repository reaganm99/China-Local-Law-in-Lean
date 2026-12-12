import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第三十八条（节选）　市容环境卫生行政主管部门工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予处分。
履职行为处分核对
-/
def check_a084b2183d8e_38 : Rule := ⟨"", "由其所在单位或者上级主管机关给予处分", some "其所在单位或者上级主管机关", none, .discipline,
    "市容环境卫生行政主管部门工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_a084b2183d8e_38 (e : Evidence) :
    review check_a084b2183d8e_38 e = .matched ↔ supported check_a084b2183d8e_38 e :=
  matched_iff check_a084b2183d8e_38 e
example : tests check_a084b2183d8e_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第三十七条（节选）　城市绿化行政主管部门和其他有关管理部门的工作人员违反本条例规定，存在玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门依法给予处分。
履职行为处分核对
-/
def check_ef3f9f89286a_37 : Rule := ⟨"", "由其所在单位或者上级主管部门依法给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "城市绿化行政主管部门和其他有关管理部门的工作人员违反本条例规定，存在玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_ef3f9f89286a_37 (e : Evidence) :
    review check_ef3f9f89286a_37 e = .matched ↔ supported check_ef3f9f89286a_37 e :=
  matched_iff check_ef3f9f89286a_37 e
example : tests check_ef3f9f89286a_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第七十条（节选）　物业管理行政主管部门、街道办事处、乡（镇）人民政府或者其他有关部门及其工作人员违反本条例规定，利用职务便利，获取不正当利益或者玩忽职守、徇私舞弊和滥用职权的，由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_1e496df3e292_70 : Rule := ⟨"", "由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "物业管理行政主管部门、街道办事处、乡（镇）人民政府或者其他有关部门及其工作人员违反本条例规定，利用职务便利，获取不正当利益或者玩忽职守、徇私舞弊和滥用职权的", []⟩
theorem rule_1e496df3e292_70 (e : Evidence) :
    review check_1e496df3e292_70 e = .matched ↔ supported check_1e496df3e292_70 e :=
  matched_iff check_1e496df3e292_70 e
example : tests check_1e496df3e292_70 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第三十三条（节选）　红色文化资源管理部门、相关单位及其工作人员违反本条例规定，未依法履行红色文化资源管理职责的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_1215724c5a0a_33 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "红色文化资源管理部门、相关单位及其工作人员违反本条例规定，未依法履行红色文化资源管理职责的", []⟩
theorem rule_1215724c5a0a_33 (e : Evidence) :
    review check_1215724c5a0a_33 e = .matched ↔ supported check_1215724c5a0a_33 e :=
  matched_iff check_1215724c5a0a_33 e
example : tests check_1215724c5a0a_33 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
