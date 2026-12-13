import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第五十六条（节选）　旗县级以上人民政府有关部门在各自职责范围内，对下列行为进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_f5d37619ae8b_56 : Rule :=
  ⟨"旗县级以上人民政府有关部门在各自职责范围内，对下列行为进行查处，并", none, "依法给予处分"⟩
theorem rule_f5d37619ae8b_56 (e : Evidence) :
    (review check_f5d37619ae8b_56 e = .supervisorBranch ∨ review check_f5d37619ae8b_56 e = .otherBranch) ↔
      identified check_f5d37619ae8b_56 e :=
  identified_iff check_f5d37619ae8b_56 e
example : tests check_f5d37619ae8b_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第十七条（节选）　价格行政执法人员在价格监督检查活动中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_b691a735d832_17 : Rule :=
  ⟨"价格行政执法人员在价格监督检查活动中有下列情形之一的，", none, "依法给予行政处分"⟩
theorem rule_b691a735d832_17 (e : Evidence) :
    (review check_b691a735d832_17 e = .supervisorBranch ∨ review check_b691a735d832_17 e = .otherBranch) ↔
      identified check_b691a735d832_17 e :=
  identified_iff check_b691a735d832_17 e
example : tests check_b691a735d832_17 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第四十七条（节选）　履行出资人职责的机构及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_f2e590ff8ada_47 : Rule :=
  ⟨"履行出资人职责的机构及其工作人员有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_f2e590ff8ada_47 (e : Evidence) :
    (review check_f2e590ff8ada_47 e = .supervisorBranch ∨ review check_f2e590ff8ada_47 e = .otherBranch) ↔
      identified check_f2e590ff8ada_47 e :=
  identified_iff check_f2e590ff8ada_47 e
example : tests check_f2e590ff8ada_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第四十二条（节选）　设区的市人民政府、旗县级人民政府及其房屋征收部门的工作人员有下列情形之一的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_ffa789dfe62e_42 : Rule :=
  ⟨"设区的市人民政府、旗县级人民政府及其房屋征收部门的工作人员有下列情形之一的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；", none, "依法给予处分"⟩
theorem rule_ffa789dfe62e_42 (e : Evidence) :
    (review check_ffa789dfe62e_42 e = .supervisorBranch ∨ review check_ffa789dfe62e_42 e = .otherBranch) ↔
      identified check_ffa789dfe62e_42 e :=
  identified_iff check_ffa789dfe62e_42 e
example : tests check_ffa789dfe62e_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第五十一条（节选）　违反本条例规定，文物收藏单位未定期对馆藏文物进行清点、核查的，由旗县级以上人民政府文物行政部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7a8372014cb8_51 : Rule :=
  ⟨"违反本条例规定，文物收藏单位未定期对馆藏文物进行清点、核查的，由旗县级以上人民政府文物行政部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_7a8372014cb8_51 (e : Evidence) :
    (review check_7a8372014cb8_51 e = .supervisorBranch ∨ review check_7a8372014cb8_51 e = .otherBranch) ↔
      identified check_7a8372014cb8_51 e :=
  identified_iff check_7a8372014cb8_51 e
example : tests check_7a8372014cb8_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第六十九条（节选）　旗县级以上人民政府旅游主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_0a3696357db0_69 : Rule :=
  ⟨"旗县级以上人民政府旅游主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，由有关部门", none, "依法给予行政处分"⟩
theorem rule_0a3696357db0_69 (e : Evidence) :
    (review check_0a3696357db0_69 e = .supervisorBranch ∨ review check_0a3696357db0_69 e = .otherBranch) ↔
      identified check_0a3696357db0_69 e :=
  identified_iff check_0a3696357db0_69 e
example : tests check_0a3696357db0_69 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第七十三条（节选）　违反本条例规定，学校、幼儿园未履行未成年人保护职责，造成未成年人权益受到侵害的，由有关部门责令改正；拒不改正或者情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_061993441a02_73 : Rule :=
  ⟨"违反本条例规定，学校、幼儿园未履行未成年人保护职责，造成未成年人权益受到侵害的，由有关部门责令改正；拒不改正或者情节严重的，", none, "依法给予处分"⟩
theorem rule_061993441a02_73 (e : Evidence) :
    (review check_061993441a02_73 e = .supervisorBranch ∨ review check_061993441a02_73 e = .otherBranch) ↔
      identified check_061993441a02_73 e :=
  identified_iff check_061993441a02_73 e
example : tests check_061993441a02_73 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第六十条（节选）　地震灾区的旗县级以上人民政府迟报、谎报、瞒报地震震情、灾情等信息的，由上级人民政府责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_92768b507d8b_60 : Rule :=
  ⟨"地震灾区的旗县级以上人民政府迟报、谎报、瞒报地震震情、灾情等信息的，由上级人民政府责令改正；", none, "依法给予处分"⟩
theorem rule_92768b507d8b_60 (e : Evidence) :
    (review check_92768b507d8b_60 e = .supervisorBranch ∨ review check_92768b507d8b_60 e = .otherBranch) ↔
      identified check_92768b507d8b_60 e :=
  identified_iff check_92768b507d8b_60 e
example : tests check_92768b507d8b_60 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第二十五条（节选）　电力行政管理部门和有关行政管理部门的工作人员违反本条例规定，有下列行为之一的，由有关部门对直接负责的主管人员和其他直接责任人员，依法给予行政处分；
处分对象与直接责任核对
-/
def check_e2c2f9f0e4c1_25 : Rule :=
  ⟨"电力行政管理部门和有关行政管理部门的工作人员违反本条例规定，有下列行为之一的，由有关部门", none, "依法给予行政处分"⟩
theorem rule_e2c2f9f0e4c1_25 (e : Evidence) :
    (review check_e2c2f9f0e4c1_25 e = .supervisorBranch ∨ review check_e2c2f9f0e4c1_25 e = .otherBranch) ↔
      identified check_e2c2f9f0e4c1_25 e :=
  identified_iff check_e2c2f9f0e4c1_25 e
example : tests check_e2c2f9f0e4c1_25 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第五十二条（节选）　在黑土地保护工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_25dcaf5699e7_52 : Rule :=
  ⟨"在黑土地保护工作中玩忽职守、滥用职权、徇私舞弊的，", none, "依法给予处分"⟩
theorem rule_25dcaf5699e7_52 (e : Evidence) :
    (review check_25dcaf5699e7_52 e = .supervisorBranch ∨ review check_25dcaf5699e7_52 e = .otherBranch) ↔
      identified check_25dcaf5699e7_52 e :=
  identified_iff check_25dcaf5699e7_52 e
example : tests check_25dcaf5699e7_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
