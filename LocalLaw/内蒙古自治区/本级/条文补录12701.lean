import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第四条（节选）　本条例所称国家出资企业，是指旗县级以上人民政府出资的国有独资企业、国有独资公司，以及国有资本控股公司、国有资本参股公司。
本法规术语与完整定义的双向比对
-/
def check_f2e590ff8ada_4 : Rule :=
  ⟨"国家出资企业", "旗县级以上人民政府出资的国有独资企业、国有独资公司，以及国有资本控股公司、国有资本参股公司"⟩
theorem rule_f2e590ff8ada_4 (e : Review) :
    assess check_f2e590ff8ada_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f2e590ff8ada_4.term = .yes ∧
      ((e.description check_f2e590ff8ada_4.meaning = .yes ∧ e.usage check_f2e590ff8ada_4.term = .no) ∨
       (e.description check_f2e590ff8ada_4.meaning = .no ∧ e.usage check_f2e590ff8ada_4.term = .yes)) :=
  conflict_iff check_f2e590ff8ada_4 e
example : tests check_f2e590ff8ada_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第四十五条（节选）　本条例所称南繁是指利用南方冬季光温适宜的气候条件进行农作物加代、繁育、制种。
本法规术语与完整定义的双向比对
-/
def check_f5708e579131_45 : Rule :=
  ⟨"南繁", "利用南方冬季光温适宜的气候条件进行农作物加代、繁育、制种"⟩
theorem rule_f5708e579131_45 (e : Review) :
    assess check_f5708e579131_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f5708e579131_45.term = .yes ∧
      ((e.description check_f5708e579131_45.meaning = .yes ∧ e.usage check_f5708e579131_45.term = .no) ∨
       (e.description check_f5708e579131_45.meaning = .no ∧ e.usage check_f5708e579131_45.term = .yes)) :=
  conflict_iff check_f5708e579131_45 e
example : tests check_f5708e579131_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第三条（节选）　本条例所称家庭成员，是指配偶、父母、子女、祖父母、外祖父母、孙子女、外孙子女、兄弟姐妹、养父母养子女、继父母继子女、岳父母、公婆等亲属。
本法规术语与完整定义的双向比对
-/
def check_ac0b4c0a419e_3 : Rule :=
  ⟨"家庭成员", "配偶、父母、子女、祖父母、外祖父母、孙子女、外孙子女、兄弟姐妹、养父母养子女、继父母继子女、岳父母、公婆等亲属"⟩
theorem rule_ac0b4c0a419e_3 (e : Review) :
    assess check_ac0b4c0a419e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ac0b4c0a419e_3.term = .yes ∧
      ((e.description check_ac0b4c0a419e_3.meaning = .yes ∧ e.usage check_ac0b4c0a419e_3.term = .no) ∨
       (e.description check_ac0b4c0a419e_3.meaning = .no ∧ e.usage check_ac0b4c0a419e_3.term = .yes)) :=
  conflict_iff check_ac0b4c0a419e_3 e
example : tests check_ac0b4c0a419e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第六十四条（节选）　本办法所称近亲属，是指配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。
本法规术语与完整定义的双向比对
-/
def check_701d4899eb57_64 : Rule :=
  ⟨"近亲属", "配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女"⟩
theorem rule_701d4899eb57_64 (e : Review) :
    assess check_701d4899eb57_64 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_701d4899eb57_64.term = .yes ∧
      ((e.description check_701d4899eb57_64.meaning = .yes ∧ e.usage check_701d4899eb57_64.term = .no) ∨
       (e.description check_701d4899eb57_64.meaning = .no ∧ e.usage check_701d4899eb57_64.term = .yes)) :=
  conflict_iff check_701d4899eb57_64 e
example : tests check_701d4899eb57_64 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第三十八条（节选）　本条例所称用人单位，是指与劳动者建立劳动关系的企业、个体经济组织、社会服务机构、国家机关、事业单位、社会团体、基金会、非法人组织等。
本法规术语与完整定义的双向比对
-/
def check_2def0354ec73_38 : Rule :=
  ⟨"用人单位", "与劳动者建立劳动关系的企业、个体经济组织、社会服务机构、国家机关、事业单位、社会团体、基金会、非法人组织等"⟩
theorem rule_2def0354ec73_38 (e : Review) :
    assess check_2def0354ec73_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2def0354ec73_38.term = .yes ∧
      ((e.description check_2def0354ec73_38.meaning = .yes ∧ e.usage check_2def0354ec73_38.term = .no) ∨
       (e.description check_2def0354ec73_38.meaning = .no ∧ e.usage check_2def0354ec73_38.term = .yes)) :=
  conflict_iff check_2def0354ec73_38 e
example : tests check_2def0354ec73_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第三条（节选）　本办法所称水工程是指水工建筑物及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_8611bd47808c_3 : Rule :=
  ⟨"水工程", "水工建筑物及其附属设施"⟩
theorem rule_8611bd47808c_3 (e : Review) :
    assess check_8611bd47808c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8611bd47808c_3.term = .yes ∧
      ((e.description check_8611bd47808c_3.meaning = .yes ∧ e.usage check_8611bd47808c_3.term = .no) ∨
       (e.description check_8611bd47808c_3.meaning = .no ∧ e.usage check_8611bd47808c_3.term = .yes)) :=
  conflict_iff check_8611bd47808c_3 e
example : tests check_8611bd47808c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第二条（节选）　本条例所称科学技术协会是指自治区、盟市、旗县(市、区)科学技术协会。
本法规术语与完整定义的双向比对
-/
def check_f5fc88e3f300_2 : Rule :=
  ⟨"科学技术协会", "自治区、盟市、旗县(市、区)科学技术协会"⟩
theorem rule_f5fc88e3f300_2 (e : Review) :
    assess check_f5fc88e3f300_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f5fc88e3f300_2.term = .yes ∧
      ((e.description check_f5fc88e3f300_2.meaning = .yes ∧ e.usage check_f5fc88e3f300_2.term = .no) ∨
       (e.description check_f5fc88e3f300_2.meaning = .no ∧ e.usage check_f5fc88e3f300_2.term = .yes)) :=
  conflict_iff check_f5fc88e3f300_2 e
example : tests check_f5fc88e3f300_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第五十二条（节选）　本条例所称精神障碍，是指由各种原因引起的感知、情感和思维等精神活动的紊乱或者异常，导致患者明显的心理痛苦或者社会适应等功能损害。
本法规术语与完整定义的双向比对
-/
def check_b498fa8ea938_52 : Rule :=
  ⟨"精神障碍", "由各种原因引起的感知、情感和思维等精神活动的紊乱或者异常，导致患者明显的心理痛苦或者社会适应等功能损害"⟩
theorem rule_b498fa8ea938_52 (e : Review) :
    assess check_b498fa8ea938_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b498fa8ea938_52.term = .yes ∧
      ((e.description check_b498fa8ea938_52.meaning = .yes ∧ e.usage check_b498fa8ea938_52.term = .no) ∨
       (e.description check_b498fa8ea938_52.meaning = .no ∧ e.usage check_b498fa8ea938_52.term = .yes)) :=
  conflict_iff check_b498fa8ea938_52 e
example : tests check_b498fa8ea938_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第二条（节选）　本条例所称饮用水水源，是指用于城乡集中式供水的江河、湖泊、水库、地下水井等地表水水源和地下水水源。
本法规术语与完整定义的双向比对
-/
def check_c8d78feeb680_2 : Rule :=
  ⟨"饮用水水源", "用于城乡集中式供水的江河、湖泊、水库、地下水井等地表水水源和地下水水源"⟩
theorem rule_c8d78feeb680_2 (e : Review) :
    assess check_c8d78feeb680_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c8d78feeb680_2.term = .yes ∧
      ((e.description check_c8d78feeb680_2.meaning = .yes ∧ e.usage check_c8d78feeb680_2.term = .no) ∨
       (e.description check_c8d78feeb680_2.meaning = .no ∧ e.usage check_c8d78feeb680_2.term = .yes)) :=
  conflict_iff check_c8d78feeb680_2 e
example : tests check_c8d78feeb680_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
