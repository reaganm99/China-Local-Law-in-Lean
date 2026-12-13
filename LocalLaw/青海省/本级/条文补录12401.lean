import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十五条（节选）　省人民代表大会选举产生的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会的代表，通过的省人民代表大会专门委员会组成人员，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_b84ce2eb02a2_65 : Rule :=
  ⟨"省人民代表大会选举产生的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会的代表，通过的省人民代表大会专门委员会组成人员，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_b84ce2eb02a2_65 (e : Evidence) :
    recorded check_b84ce2eb02a2_65 e = true ↔ e.inScope check_b84ce2eb02a2_65.context = true ∧
      e.sameMatter = true ∧ required check_b84ce2eb02a2_65 e :=
  recorded_iff check_b84ce2eb02a2_65 e
example : tests check_b84ce2eb02a2_65 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第四十条（节选）　工会组织及其工作人员不依法履行工资集体协商相关职责，损害职工权益的，由同级工会或者上级工会责令改正，并视情节轻重依照有关规定给予处分。
备选经办方的同案记录
-/
def check_2e4dd505878b_40 : Rule :=
  ⟨"工会组织及其工作人员不依法履行工资集体协商相关职责，损害职工权益的，", "同级工会", .either "上级工会", "责令改正，并视情节轻重依照有关规定给予处分"⟩
theorem rule_2e4dd505878b_40 (e : Evidence) :
    recorded check_2e4dd505878b_40 e = true ↔ e.inScope check_2e4dd505878b_40.context = true ∧
      e.sameMatter = true ∧ required check_2e4dd505878b_40 e :=
  recorded_iff check_2e4dd505878b_40 e
example : tests check_2e4dd505878b_40 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第四条（节选）　居民委员会的建制应当保持稳定，其设立、撤销、规模调整，由街道办事处提出，报不设区的市、市辖区人民政府决定。
明列经办方与办理记录
-/
def check_2e3d8934cd13_4 : Rule :=
  ⟨"居民委员会的建制应当保持稳定，其设立、撤销、规模调整，", "街道办事处", .listed, "提出，报不设区的市、市辖区人民政府决定"⟩
theorem rule_2e3d8934cd13_4 (e : Evidence) :
    recorded check_2e3d8934cd13_4 e = true ↔ e.inScope check_2e3d8934cd13_4.context = true ∧
      e.sameMatter = true ∧ required check_2e3d8934cd13_4 e :=
  recorded_iff check_2e3d8934cd13_4 e
example : tests check_2e3d8934cd13_4 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十五条（节选）　国有文物收藏单位不具备收藏珍贵文物条件的，其收藏的珍贵文物由省人民政府文物行政部门指定具备收藏条件的单位代为收藏。
明列经办方与办理记录
-/
def check_b050fcd417b2_35 : Rule :=
  ⟨"国有文物收藏单位不具备收藏珍贵文物条件的，其收藏的珍贵文物", "省人民政府文物行政部门", .listed, "指定具备收藏条件的单位代为收藏"⟩
theorem rule_b050fcd417b2_35 (e : Evidence) :
    recorded check_b050fcd417b2_35 e = true ↔ e.inScope check_b050fcd417b2_35.context = true ∧
      e.sameMatter = true ∧ required check_b050fcd417b2_35 e :=
  recorded_iff check_b050fcd417b2_35 e
example : tests check_b050fcd417b2_35 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十一条（节选）　外国人进入我省渔业水域从事渔业资源调查，采集水生动植物标本，拍摄鱼类或者其他水生动植物影片、图片，必须经国务院有关主管部门批准，由省渔业行政主管部门办理手续后进行。
明列经办方与办理记录
-/
def check_a0f29f0a6fec_11 : Rule :=
  ⟨"外国人进入我省渔业水域从事渔业资源调查，采集水生动植物标本，拍摄鱼类或者其他水生动植物影片、图片，必须经国务院有关主管部门批准，", "省渔业行政主管部门", .listed, "办理手续后进行"⟩
theorem rule_a0f29f0a6fec_11 (e : Evidence) :
    recorded check_a0f29f0a6fec_11 e = true ↔ e.inScope check_a0f29f0a6fec_11.context = true ∧
      e.sameMatter = true ∧ required check_a0f29f0a6fec_11 e :=
  recorded_iff check_a0f29f0a6fec_11 e
example : tests check_a0f29f0a6fec_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第九条（节选）　执行委员会是理事会的常设执行机构，主持红十字会的日常工作，其人员组成由理事会决定，向理事会负责并报告工作。
明列经办方与办理记录
-/
def check_47495c5b81e5_9 : Rule :=
  ⟨"执行委员会是理事会的常设执行机构，主持红十字会的日常工作，其人员组成", "理事会", .listed, "决定，向理事会负责并报告工作"⟩
theorem rule_47495c5b81e5_9 (e : Evidence) :
    recorded check_47495c5b81e5_9 e = true ↔ e.inScope check_47495c5b81e5_9.context = true ∧
      e.sameMatter = true ∧ required check_47495c5b81e5_9 e :=
  recorded_iff check_47495c5b81e5_9 e
example : tests check_47495c5b81e5_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省实行国家工作人员宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
原文节选
第七条（节选）　省人民政府、省监察委员会、省高级人民法院和省人民检察院任命国家工作人员的宣誓仪式分别由任命机关组织。
明列经办方与办理记录
-/
def check_5b031be392b9_7 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院和省人民检察院任命国家工作人员的宣誓仪式分别", "任命机关", .listed, "组织"⟩
theorem rule_5b031be392b9_7 (e : Evidence) :
    recorded check_5b031be392b9_7 e = true ↔ e.inScope check_5b031be392b9_7.context = true ∧
      e.sameMatter = true ∧ required check_5b031be392b9_7 e :=
  recorded_iff check_5b031be392b9_7 e
example : tests check_5b031be392b9_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第十六条（节选）　未成年人父母因死亡或者丧失监护能力无法履行家庭教育义务的，由依法确定的其他监护人履行家庭教育义务。
明列经办方与办理记录
-/
def check_640598eb8fb8_16 : Rule :=
  ⟨"未成年人父母因死亡或者丧失监护能力无法履行家庭教育义务的，", "依法确定的其他监护人", .listed, "履行家庭教育义务"⟩
theorem rule_640598eb8fb8_16 (e : Evidence) :
    recorded check_640598eb8fb8_16 e = true ↔ e.inScope check_640598eb8fb8_16.context = true ∧
      e.sameMatter = true ∧ required check_640598eb8fb8_16 e :=
  recorded_iff check_640598eb8fb8_16 e
example : tests check_640598eb8fb8_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十五条（节选）　退耕还林还草工程和退牧还草工程由林业草原行政主管部门负责组织管理，实行集体或者个体承包。
明列经办方与办理记录
-/
def check_485e4db4bdc5_25 : Rule :=
  ⟨"退耕还林还草工程和退牧还草工程", "林业草原行政主管部门", .listed, "负责组织管理，实行集体或者个体承包"⟩
theorem rule_485e4db4bdc5_25 (e : Evidence) :
    recorded check_485e4db4bdc5_25 e = true ↔ e.inScope check_485e4db4bdc5_25.context = true ∧
      e.sameMatter = true ∧ required check_485e4db4bdc5_25 e :=
  recorded_iff check_485e4db4bdc5_25 e
example : tests check_485e4db4bdc5_25 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
