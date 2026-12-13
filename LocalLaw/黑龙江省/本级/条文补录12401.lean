import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第六十七条（节选）　省人民代表大会选举产生的省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会组成人员，选举的本省出席全国人民代表大会代表名单，由省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_812790524f39_67 : Rule :=
  ⟨"省人民代表大会选举产生的省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会组成人员，选举的本省出席全国人民代表大会代表名单，", "省人民代表大会", .listed, "公告予以公布"⟩
theorem rule_812790524f39_67 (e : Evidence) :
    recorded check_812790524f39_67 e = true ↔ e.inScope check_812790524f39_67.context = true ∧
      e.sameMatter = true ∧ required check_812790524f39_67 e :=
  recorded_iff check_812790524f39_67 e
example : tests check_812790524f39_67 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第三十八条（节选）　用人单位违反休息休假规定的，由人力资源和社会保障行政部门按照国家有关规定责令其支付工资报酬。
明列经办方与办理记录
-/
def check_87247e0a3ac6_38 : Rule :=
  ⟨"用人单位违反休息休假规定的，", "人力资源和社会保障行政部门", .listed, "按照国家有关规定责令其支付工资报酬"⟩
theorem rule_87247e0a3ac6_38 (e : Evidence) :
    recorded check_87247e0a3ac6_38 e = true ↔ e.inScope check_87247e0a3ac6_38.context = true ∧
      e.sameMatter = true ∧ required check_87247e0a3ac6_38 e :=
  recorded_iff check_87247e0a3ac6_38 e
example : tests check_87247e0a3ac6_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十九条（节选）　当选代表名单由选举委员会予以公布。
明列经办方与办理记录
-/
def check_187968d4aeae_49 : Rule :=
  ⟨"当选代表名单", "选举委员会", .listed, "予以公布"⟩
theorem rule_187968d4aeae_49 (e : Evidence) :
    recorded check_187968d4aeae_49 e = true ↔ e.inScope check_187968d4aeae_49.context = true ∧
      e.sameMatter = true ∧ required check_187968d4aeae_49 e :=
  recorded_iff check_187968d4aeae_49 e
example : tests check_187968d4aeae_49 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第五十三条（节选）　违反本条例，在城市、镇规划区内，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设。
明列经办方与办理记录
-/
def check_2f5df1a2147b_53 : Rule :=
  ⟨"违反本条例，在城市、镇规划区内，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，", "县级以上人民政府城乡规划主管部门", .listed, "责令停止建设"⟩
theorem rule_2f5df1a2147b_53 (e : Evidence) :
    recorded check_2f5df1a2147b_53 e = true ↔ e.inScope check_2f5df1a2147b_53.context = true ∧
      e.sameMatter = true ∧ required check_2f5df1a2147b_53 e :=
  recorded_iff check_2f5df1a2147b_53 e
example : tests check_2f5df1a2147b_53 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第十六条（节选）　工程竣工后由施工单位负责清理现场，恢复原状。
明列经办方与办理记录
-/
def check_93bd5f27463b_16 : Rule :=
  ⟨"工程竣工后", "施工单位", .listed, "负责清理现场，恢复原状"⟩
theorem rule_93bd5f27463b_16 (e : Evidence) :
    recorded check_93bd5f27463b_16 e = true ↔ e.inScope check_93bd5f27463b_16.context = true ∧
      e.sameMatter = true ∧ required check_93bd5f27463b_16 e :=
  recorded_iff check_93bd5f27463b_16 e
example : tests check_93bd5f27463b_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
