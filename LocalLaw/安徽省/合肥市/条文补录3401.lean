import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第三十一条（节选）　国家工作人员在三河历史文化名镇保护管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级行政主管部门给予处分。
履职行为处分核对
-/
def check_bc246a44de47_31 : Rule := ⟨"", "由其所在单位或者上级行政主管部门给予处分", some "其所在单位或者上级行政主管部门", none, .discipline,
    "国家工作人员在三河历史文化名镇保护管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_bc246a44de47_31 (e : Evidence) :
    review check_bc246a44de47_31 e = .matched ↔ supported check_bc246a44de47_31 e :=
  matched_iff check_bc246a44de47_31 e
example : tests check_bc246a44de47_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第二十五条（节选）　市、县（市）区体育行政主管部门和其他有关部门及其工作人员在全民健身场地设施建设和管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f42f52b7c44c_25 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市）区体育行政主管部门和其他有关部门及其工作人员在全民健身场地设施建设和管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f42f52b7c44c_25 (e : Evidence) :
    review check_f42f52b7c44c_25 e = .matched ↔ supported check_f42f52b7c44c_25 e :=
  matched_iff check_f42f52b7c44c_25 e
example : tests check_f42f52b7c44c_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第三十四条（节选）　依法行使公园管理职责的单位及其工作人员玩忽职守、滥用职权、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_d615cb1ded8d_34 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "依法行使公园管理职责的单位及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_d615cb1ded8d_34 (e : Evidence) :
    review check_d615cb1ded8d_34 e = .matched ↔ supported check_d615cb1ded8d_34 e :=
  matched_iff check_d615cb1ded8d_34 e
example : tests check_d615cb1ded8d_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第二十七条（节选）　市、县（市）区人民政府及其有关部门工作人员在制止餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_19c55b744c7d_27 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市）区人民政府及其有关部门工作人员在制止餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_19c55b744c7d_27 (e : Evidence) :
    review check_19c55b744c7d_27 e = .matched ↔ supported check_19c55b744c7d_27 e :=
  matched_iff check_19c55b744c7d_27 e
example : tests check_19c55b744c7d_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第五十三条（节选）　市、县（市）区生态环境主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c18dfeedc321_53 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市）区生态环境主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c18dfeedc321_53 (e : Evidence) :
    review check_c18dfeedc321_53 e = .matched ↔ supported check_c18dfeedc321_53 e :=
  matched_iff check_c18dfeedc321_53 e
example : tests check_c18dfeedc321_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第三十一条（节选）　城乡建设行政主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b6de4ce093af_31 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "城乡建设行政主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b6de4ce093af_31 (e : Evidence) :
    review check_b6de4ce093af_31 e = .matched ↔ supported check_b6de4ce093af_31 e :=
  matched_iff check_b6de4ce093af_31 e
example : tests check_b6de4ce093af_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第四十四条（节选）　国家机关及其工作人员在城市更新工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_efbf6f3cbffc_44 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在城市更新工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_efbf6f3cbffc_44 (e : Evidence) :
    review check_efbf6f3cbffc_44 e = .matched ↔ supported check_efbf6f3cbffc_44 e :=
  matched_iff check_efbf6f3cbffc_44 e
example : tests check_efbf6f3cbffc_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第三十八条（节选）　绿化行政主管部门以及其他有关行政管理部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分。
履职行为行政处分核对
-/
def check_b01603cd0151_38 : Rule := ⟨"", "由其所在单位或者上级主管机关给予行政处分", some "其所在单位或者上级主管机关", none, .administrative,
    "绿化行政主管部门以及其他有关行政管理部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_b01603cd0151_38 (e : Evidence) :
    review check_b01603cd0151_38 e = .matched ↔ supported check_b01603cd0151_38 e :=
  matched_iff check_b01603cd0151_38 e
example : tests check_b01603cd0151_38 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第三十六条（节选）　有关部门及其工作人员在文明行为促进工作中，滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_78a127bf9176_36 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关部门及其工作人员在文明行为促进工作中，滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_78a127bf9176_36 (e : Evidence) :
    review check_78a127bf9176_36 e = .matched ↔ supported check_78a127bf9176_36 e :=
  matched_iff check_78a127bf9176_36 e
example : tests check_78a127bf9176_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第三十二条（节选）　市、县（市）区城市管理主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f48c7f0b6012_32 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市）区城市管理主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f48c7f0b6012_32 (e : Evidence) :
    review check_f48c7f0b6012_32 e = .matched ↔ supported check_f48c7f0b6012_32 e :=
  matched_iff check_f48c7f0b6012_32 e
example : tests check_f48c7f0b6012_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第二十六条（节选）　生态环境行政主管部门和其他有关部门及其工作人员滥用职权、徇私舞弊、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_9fa3009e1518_26 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "生态环境行政主管部门和其他有关部门及其工作人员滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_9fa3009e1518_26 (e : Evidence) :
    review check_9fa3009e1518_26 e = .matched ↔ supported check_9fa3009e1518_26 e :=
  matched_iff check_9fa3009e1518_26 e
example : tests check_9fa3009e1518_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第五十一条（节选）　市、县（市）区知识产权主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f5d3abf38a96_51 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市）区知识产权主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f5d3abf38a96_51 (e : Evidence) :
    review check_f5d3abf38a96_51 e = .matched ↔ supported check_f5d3abf38a96_51 e :=
  matched_iff check_f5d3abf38a96_51 e
example : tests check_f5d3abf38a96_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第五十三条（节选）　市、县（市）区人民政府城乡建设行政主管部门和其他有关部门及其工作人员违反本办法规定，在绿色建筑监督管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_70211215ceab_53 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市）区人民政府城乡建设行政主管部门和其他有关部门及其工作人员违反本办法规定，在绿色建筑监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_70211215ceab_53 (e : Evidence) :
    review check_70211215ceab_53 e = .matched ↔ supported check_70211215ceab_53 e :=
  matched_iff check_70211215ceab_53 e
example : tests check_70211215ceab_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第三十三条（节选）　有关部门或者单位，在饮用水水源管理、保护工作中，不依法履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a377b3df02c0_33 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关部门或者单位，在饮用水水源管理、保护工作中，不依法履行职责的", []⟩
theorem rule_a377b3df02c0_33 (e : Evidence) :
    review check_a377b3df02c0_33 e = .matched ↔ supported check_a377b3df02c0_33 e :=
  matched_iff check_a377b3df02c0_33 e
example : tests check_a377b3df02c0_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
