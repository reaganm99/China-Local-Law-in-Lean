import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第十三条（节选）　以植树以外的方式义务植树的具体折算办法由省人民政府绿化委员会制定。
指定主体实际经办的核对
-/
def check_2893ef6bba5b_13 : Rule :=
  ⟨"以植树以外的方式义务植树的具体折算办法由", "省人民政府绿化委员会", "制定", .routine⟩
theorem rule_2893ef6bba5b_13 (e : Evidence) :
    completed check_2893ef6bba5b_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_2893ef6bba5b_13.scope = .yes ∧
    e.identity check_2893ef6bba5b_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2893ef6bba5b_13.office check_2893ef6bba5b_13.task = .yes ∧
    e.recorded check_2893ef6bba5b_13.office check_2893ef6bba5b_13.task = .yes ∧ routeCheck check_2893ef6bba5b_13.route e = .yes :=
  completed_iff check_2893ef6bba5b_13 e
example : tests check_2893ef6bba5b_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十二条（节选）　产品质量监督检查目录由省人民政府市场监督管理部门会同有关部门制定，经省人民政府批准发布。
指定主体共同办理的核对
-/
def check_aa7ebbb6ff91_12 : Rule :=
  ⟨"产品质量监督检查目录由", "省人民政府市场监督管理部门", "会同有关部门制定，经省人民政府批准发布", .coordination⟩
theorem rule_aa7ebbb6ff91_12 (e : Evidence) :
    completed check_aa7ebbb6ff91_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa7ebbb6ff91_12.scope = .yes ∧
    e.identity check_aa7ebbb6ff91_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa7ebbb6ff91_12.office check_aa7ebbb6ff91_12.task = .yes ∧
    e.recorded check_aa7ebbb6ff91_12.office check_aa7ebbb6ff91_12.task = .yes ∧ routeCheck check_aa7ebbb6ff91_12.route e = .yes :=
  completed_iff check_aa7ebbb6ff91_12 e
example : tests check_aa7ebbb6ff91_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十三条（节选）　代表建议需要2个以上单位共同研究办理的,由有关单位会同办理或者分别办理。
指定主体共同办理的核对
-/
def check_50fde4d989b9_23 : Rule :=
  ⟨"代表建议需要2个以上单位共同研究办理的,由", "有关单位", "会同办理或者分别办理", .coordination⟩
theorem rule_50fde4d989b9_23 (e : Evidence) :
    completed check_50fde4d989b9_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_50fde4d989b9_23.scope = .yes ∧
    e.identity check_50fde4d989b9_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_50fde4d989b9_23.office check_50fde4d989b9_23.task = .yes ∧
    e.recorded check_50fde4d989b9_23.office check_50fde4d989b9_23.task = .yes ∧ routeCheck check_50fde4d989b9_23.route e = .yes :=
  completed_iff check_50fde4d989b9_23 e
example : tests check_50fde4d989b9_23 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_8e9648ee3ad4_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_8e9648ee3ad4_4 (e : Evidence) :
    completed check_8e9648ee3ad4_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e9648ee3ad4_4.scope = .yes ∧
    e.identity check_8e9648ee3ad4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e9648ee3ad4_4.office check_8e9648ee3ad4_4.task = .yes ∧
    e.recorded check_8e9648ee3ad4_4.office check_8e9648ee3ad4_4.task = .yes ∧ routeCheck check_8e9648ee3ad4_4.route e = .yes :=
  completed_iff check_8e9648ee3ad4_4 e
example : tests check_8e9648ee3ad4_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十三条（节选）　供销合作社所属单位依法取得相应法人资格，享有法人财产权，独立承担民事责任。
指定主体实际经办的核对
-/
def check_8cb4a4378733_13 : Rule :=
  ⟨"供销合作社所属单位", "供销合作社所属单位", "依法取得相应法人资格，享有法人财产权，独立承担民事责任", .routine⟩
theorem rule_8cb4a4378733_13 (e : Evidence) :
    completed check_8cb4a4378733_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_8cb4a4378733_13.scope = .yes ∧
    e.identity check_8cb4a4378733_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8cb4a4378733_13.office check_8cb4a4378733_13.task = .yes ∧
    e.recorded check_8cb4a4378733_13.office check_8cb4a4378733_13.task = .yes ∧ routeCheck check_8cb4a4378733_13.route e = .yes :=
  completed_iff check_8cb4a4378733_13 e
example : tests check_8cb4a4378733_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第八条（节选）　保健用品评审专家组管理办法由省人民政府另行制定。
指定主体实际经办的核对
-/
def check_a61d605622df_8 : Rule :=
  ⟨"保健用品评审专家组管理办法由", "省人民政府", "另行制定", .routine⟩
theorem rule_a61d605622df_8 (e : Evidence) :
    completed check_a61d605622df_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_a61d605622df_8.scope = .yes ∧
    e.identity check_a61d605622df_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a61d605622df_8.office check_a61d605622df_8.task = .yes ∧
    e.recorded check_a61d605622df_8.office check_a61d605622df_8.task = .yes ∧ routeCheck check_a61d605622df_8.route e = .yes :=
  completed_iff check_a61d605622df_8 e
example : tests check_a61d605622df_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二十八条（节选）　农业技术推广机构开展服务性经营和有偿服务的收入，主要用于发展农业技术推广事业，部分用于改善职工工作、生活条件，奖励有成绩的农业技术人员。
指定主体实际经办的核对
-/
def check_84fb2e1917f4_28 : Rule :=
  ⟨"农业技术推广机构", "农业技术推广机构", "开展服务性经营和有偿服务的收入，主要用于发展农业技术推广事业，部分用于改善职工工作、生活条件，奖励有成绩的农业技术人员", .routine⟩
theorem rule_84fb2e1917f4_28 (e : Evidence) :
    completed check_84fb2e1917f4_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_84fb2e1917f4_28.scope = .yes ∧
    e.identity check_84fb2e1917f4_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84fb2e1917f4_28.office check_84fb2e1917f4_28.task = .yes ∧
    e.recorded check_84fb2e1917f4_28.office check_84fb2e1917f4_28.task = .yes ∧ routeCheck check_84fb2e1917f4_28.route e = .yes :=
  completed_iff check_84fb2e1917f4_28 e
example : tests check_84fb2e1917f4_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第十二条（节选）　集体经济组织依法享有集体资产的经营权。
指定主体实际经办的核对
-/
def check_32375b969118_12 : Rule :=
  ⟨"集体经济组织", "集体经济组织", "依法享有集体资产的经营权", .routine⟩
theorem rule_32375b969118_12 (e : Evidence) :
    completed check_32375b969118_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_32375b969118_12.scope = .yes ∧
    e.identity check_32375b969118_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32375b969118_12.office check_32375b969118_12.task = .yes ∧
    e.recorded check_32375b969118_12.office check_32375b969118_12.task = .yes ∧ routeCheck check_32375b969118_12.route e = .yes :=
  completed_iff check_32375b969118_12 e
example : tests check_32375b969118_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第八条（节选）　省、设区的市、自治州人民代表大会常务委员会主持本级人民代表大会代表的选举，指导本行政区域内县乡两级人民代表大会代表的选举工作。
指定主体实际经办的核对
-/
def check_e5d95655f0a8_8 : Rule :=
  ⟨"省、设区的市、自治州人民代表大会常务委员会", "省、设区的市、自治州人民代表大会常务委员会", "主持本级人民代表大会代表的选举，指导本行政区域内县乡两级人民代表大会代表的选举工作", .routine⟩
theorem rule_e5d95655f0a8_8 (e : Evidence) :
    completed check_e5d95655f0a8_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_e5d95655f0a8_8.scope = .yes ∧
    e.identity check_e5d95655f0a8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e5d95655f0a8_8.office check_e5d95655f0a8_8.task = .yes ∧
    e.recorded check_e5d95655f0a8_8.office check_e5d95655f0a8_8.task = .yes ∧ routeCheck check_e5d95655f0a8_8.route e = .yes :=
  completed_iff check_e5d95655f0a8_8 e
example : tests check_e5d95655f0a8_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四条（节选）　各级人民代表大会及其常务委员会在本行政区域内保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威。
指定主体实际经办的核对
-/
def check_dd21c7ed0347_4 : Rule :=
  ⟨"各级人民代表大会及其常务委员会", "各级人民代表大会及其常务委员会", "在本行政区域内保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威", .routine⟩
theorem rule_dd21c7ed0347_4 (e : Evidence) :
    completed check_dd21c7ed0347_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_dd21c7ed0347_4.scope = .yes ∧
    e.identity check_dd21c7ed0347_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dd21c7ed0347_4.office check_dd21c7ed0347_4.task = .yes ∧
    e.recorded check_dd21c7ed0347_4.office check_dd21c7ed0347_4.task = .yes ∧ routeCheck check_dd21c7ed0347_4.route e = .yes :=
  completed_iff check_dd21c7ed0347_4 e
example : tests check_dd21c7ed0347_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第七条（节选）　各级人民代表大会常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_dd21c7ed0347_7 : Rule :=
  ⟨"各级人民代表大会常务委员会", "各级人民代表大会常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_dd21c7ed0347_7 (e : Evidence) :
    completed check_dd21c7ed0347_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_dd21c7ed0347_7.scope = .yes ∧
    e.identity check_dd21c7ed0347_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dd21c7ed0347_7.office check_dd21c7ed0347_7.task = .yes ∧
    e.recorded check_dd21c7ed0347_7.office check_dd21c7ed0347_7.task = .yes ∧ routeCheck check_dd21c7ed0347_7.route e = .yes :=
  completed_iff check_dd21c7ed0347_7 e
example : tests check_dd21c7ed0347_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第十四条（节选）　户籍不在本社区、在本社区工作六个月以上的社区工作者，本人书面申请参加选举的，由居民选举委员会确认并进行登记。
指定主体实际经办的核对
-/
def check_4b702b7d787b_14 : Rule :=
  ⟨"户籍不在本社区、在本社区工作六个月以上的社区工作者，本人书面申请参加选举的，由", "居民选举委员会", "确认并进行登记", .routine⟩
theorem rule_4b702b7d787b_14 (e : Evidence) :
    completed check_4b702b7d787b_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b702b7d787b_14.scope = .yes ∧
    e.identity check_4b702b7d787b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b702b7d787b_14.office check_4b702b7d787b_14.task = .yes ∧
    e.recorded check_4b702b7d787b_14.office check_4b702b7d787b_14.task = .yes ∧ routeCheck check_4b702b7d787b_14.route e = .yes :=
  completed_iff check_4b702b7d787b_14 e
example : tests check_4b702b7d787b_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三十一条（节选）　同一建筑物内的多个生产经营单位共同委托物业服务企业或者其他管理人进行管理的，由物业服务企业或者其他管理人依照法律规定和委托协议承担其管理范围内的安全生产管理职责。
指定主体实际经办的核对
-/
def check_440172a91365_31 : Rule :=
  ⟨"同一建筑物内的多个生产经营单位共同委托物业服务企业或者其他管理人进行管理的，由", "物业服务企业或者其他管理人", "依照法律规定和委托协议承担其管理范围内的安全生产管理职责", .routine⟩
theorem rule_440172a91365_31 (e : Evidence) :
    completed check_440172a91365_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_440172a91365_31.scope = .yes ∧
    e.identity check_440172a91365_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_440172a91365_31.office check_440172a91365_31.task = .yes ∧
    e.recorded check_440172a91365_31.office check_440172a91365_31.task = .yes ∧ routeCheck check_440172a91365_31.route e = .yes :=
  completed_iff check_440172a91365_31 e
example : tests check_440172a91365_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第四十八条（节选）　暂时停止代表执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告。
指定主体实际经办的核对
-/
def check_e614d2d8eabb_48 : Rule :=
  ⟨"暂时停止代表执行代表职务，由", "代表资格审查委员会", "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告", .routine⟩
theorem rule_e614d2d8eabb_48 (e : Evidence) :
    completed check_e614d2d8eabb_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_e614d2d8eabb_48.scope = .yes ∧
    e.identity check_e614d2d8eabb_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e614d2d8eabb_48.office check_e614d2d8eabb_48.task = .yes ∧
    e.recorded check_e614d2d8eabb_48.office check_e614d2d8eabb_48.task = .yes ∧ routeCheck check_e614d2d8eabb_48.route e = .yes :=
  completed_iff check_e614d2d8eabb_48 e
example : tests check_e614d2d8eabb_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第六条（节选）　不设区的市、市辖区的人民政府和街道办事处对居民委员会的工作给予指导、支持和帮助。
指定主体实际经办的核对
-/
def check_39e9a4982da2_6 : Rule :=
  ⟨"不设区的市、市辖区的人民政府和街道办事处", "不设区的市、市辖区的人民政府和街道办事处", "对居民委员会的工作给予指导、支持和帮助", .routine⟩
theorem rule_39e9a4982da2_6 (e : Evidence) :
    completed check_39e9a4982da2_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_39e9a4982da2_6.scope = .yes ∧
    e.identity check_39e9a4982da2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_39e9a4982da2_6.office check_39e9a4982da2_6.task = .yes ∧
    e.recorded check_39e9a4982da2_6.office check_39e9a4982da2_6.task = .yes ∧ routeCheck check_39e9a4982da2_6.route e = .yes :=
  completed_iff check_39e9a4982da2_6 e
example : tests check_39e9a4982da2_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第二条（节选）　村民委员会向村民会议、村民代表会议负责并报告工作。
指定主体实际经办的核对
-/
def check_9c33de8baf07_2 : Rule :=
  ⟨"村民委员会", "村民委员会", "向村民会议、村民代表会议负责并报告工作", .routine⟩
theorem rule_9c33de8baf07_2 (e : Evidence) :
    completed check_9c33de8baf07_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c33de8baf07_2.scope = .yes ∧
    e.identity check_9c33de8baf07_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c33de8baf07_2.office check_9c33de8baf07_2.task = .yes ∧
    e.recorded check_9c33de8baf07_2.office check_9c33de8baf07_2.task = .yes ∧ routeCheck check_9c33de8baf07_2.route e = .yes :=
  completed_iff check_9c33de8baf07_2 e
example : tests check_9c33de8baf07_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第四十条（节选）　上级国家机关对民族自治地方举办的州庆、县庆活动给予必要的帮助和指导。
指定主体实际经办的核对
-/
def check_3c5c2a096c79_40 : Rule :=
  ⟨"上级国家机关", "上级国家机关", "对民族自治地方举办的州庆、县庆活动给予必要的帮助和指导", .routine⟩
theorem rule_3c5c2a096c79_40 (e : Evidence) :
    completed check_3c5c2a096c79_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c5c2a096c79_40.scope = .yes ∧
    e.identity check_3c5c2a096c79_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c5c2a096c79_40.office check_3c5c2a096c79_40.task = .yes ∧
    e.recorded check_3c5c2a096c79_40.office check_3c5c2a096c79_40.task = .yes ∧ routeCheck check_3c5c2a096c79_40.route e = .yes :=
  completed_iff check_3c5c2a096c79_40 e
example : tests check_3c5c2a096c79_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十六条（节选）　工会帮助、指导新就业形态劳动者与平台企业、平台用工合作企业依法订立和履行劳动合同，并与用人单位建立集体协商机制，维护新就业形态劳动者的合法权益。
指定主体实际经办的核对
-/
def check_43176c0f8570_26 : Rule :=
  ⟨"工会帮助、指导新就业形态劳动者与平台企业、平台用工合作企业", "工会帮助、指导新就业形态劳动者与平台企业、平台用工合作企业", "依法订立和履行劳动合同，并与用人单位建立集体协商机制，维护新就业形态劳动者的合法权益", .routine⟩
theorem rule_43176c0f8570_26 (e : Evidence) :
    completed check_43176c0f8570_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_43176c0f8570_26.scope = .yes ∧
    e.identity check_43176c0f8570_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43176c0f8570_26.office check_43176c0f8570_26.task = .yes ∧
    e.recorded check_43176c0f8570_26.office check_43176c0f8570_26.task = .yes ∧ routeCheck check_43176c0f8570_26.route e = .yes :=
  completed_iff check_43176c0f8570_26 e
example : tests check_43176c0f8570_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十七条（节选）　基层工会设立劳动法律监督委员会或者监督小组，负责本区域、本行业或者本单位的工会劳动法律监督工作。
指定主体实际经办的核对
-/
def check_43176c0f8570_27 : Rule :=
  ⟨"基层工会", "基层工会", "设立劳动法律监督委员会或者监督小组，负责本区域、本行业或者本单位的工会劳动法律监督工作", .routine⟩
theorem rule_43176c0f8570_27 (e : Evidence) :
    completed check_43176c0f8570_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_43176c0f8570_27.scope = .yes ∧
    e.identity check_43176c0f8570_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43176c0f8570_27.office check_43176c0f8570_27.task = .yes ∧
    e.recorded check_43176c0f8570_27.office check_43176c0f8570_27.task = .yes ∧ routeCheck check_43176c0f8570_27.route e = .yes :=
  completed_iff check_43176c0f8570_27 e
example : tests check_43176c0f8570_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十六条（节选）　省广播电视行政管理部门对经批准设立的广播电视台实行不定期抽查和三年定期检查制度。
指定主体实际经办的核对
-/
def check_375899f30040_16 : Rule :=
  ⟨"省广播电视行政管理部门", "省广播电视行政管理部门", "对经批准设立的广播电视台实行不定期抽查和三年定期检查制度", .routine⟩
theorem rule_375899f30040_16 (e : Evidence) :
    completed check_375899f30040_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_375899f30040_16.scope = .yes ∧
    e.identity check_375899f30040_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_375899f30040_16.office check_375899f30040_16.task = .yes ∧
    e.recorded check_375899f30040_16.office check_375899f30040_16.task = .yes ∧ routeCheck check_375899f30040_16.route e = .yes :=
  completed_iff check_375899f30040_16 e
example : tests check_375899f30040_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十七条（节选）　省政务服务中心会同同级大数据管理部门,按照全国一体化在线政务服务平台建设要求,遵循规范化、标准化、集约化、数字化、移动化、智能化原则,建设在线政务服务平台,并负责安全保障和运营管理。
指定主体共同办理的核对
-/
def check_8c04426c8c57_17 : Rule :=
  ⟨"省政务服务中心", "省政务服务中心", "会同同级大数据管理部门,按照全国一体化在线政务服务平台建设要求,遵循规范化、标准化、集约化、数字化、移动化、智能化原则,建设在线政务服务平台,并负责安全保障和运营管理", .coordination⟩
theorem rule_8c04426c8c57_17 (e : Evidence) :
    completed check_8c04426c8c57_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_8c04426c8c57_17.scope = .yes ∧
    e.identity check_8c04426c8c57_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8c04426c8c57_17.office check_8c04426c8c57_17.task = .yes ∧
    e.recorded check_8c04426c8c57_17.office check_8c04426c8c57_17.task = .yes ∧ routeCheck check_8c04426c8c57_17.route e = .yes :=
  completed_iff check_8c04426c8c57_17 e
example : tests check_8c04426c8c57_17 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四十九条（节选）　省人民政府政务服务管理机构指导省政务服务中心建立完善政务服务监测系统,监测政务服务事项、效率、质量等信息数据,实现监测数据可视化展示。
指定主体实际经办的核对
-/
def check_8c04426c8c57_49 : Rule :=
  ⟨"省人民政府政务服务管理机构指导省政务服务中心", "省人民政府政务服务管理机构指导省政务服务中心", "建立完善政务服务监测系统,监测政务服务事项、效率、质量等信息数据,实现监测数据可视化展示", .routine⟩
theorem rule_8c04426c8c57_49 (e : Evidence) :
    completed check_8c04426c8c57_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_8c04426c8c57_49.scope = .yes ∧
    e.identity check_8c04426c8c57_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8c04426c8c57_49.office check_8c04426c8c57_49.task = .yes ∧
    e.recorded check_8c04426c8c57_49.office check_8c04426c8c57_49.task = .yes ∧ routeCheck check_8c04426c8c57_49.route e = .yes :=
  completed_iff check_8c04426c8c57_49 e
example : tests check_8c04426c8c57_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第十四条（节选）　省住房和城乡建设行政主管部门会同省发展改革、经济和信息化部门根据国家产业政策及新型墙体材料目录，结合本省实际，组织制定、调整并公布本省新型墙体材料产品目录和墙体材料生产技术、工艺、设备分类目录。
指定主体共同办理的核对
-/
def check_4a6f1fae5f98_14 : Rule :=
  ⟨"省住房和城乡建设行政主管部门", "省住房和城乡建设行政主管部门", "会同省发展改革、经济和信息化部门根据国家产业政策及新型墙体材料目录，结合本省实际，组织制定、调整并公布本省新型墙体材料产品目录和墙体材料生产技术、工艺、设备分类目录", .coordination⟩
theorem rule_4a6f1fae5f98_14 (e : Evidence) :
    completed check_4a6f1fae5f98_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a6f1fae5f98_14.scope = .yes ∧
    e.identity check_4a6f1fae5f98_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a6f1fae5f98_14.office check_4a6f1fae5f98_14.task = .yes ∧
    e.recorded check_4a6f1fae5f98_14.office check_4a6f1fae5f98_14.task = .yes ∧ routeCheck check_4a6f1fae5f98_14.route e = .yes :=
  completed_iff check_4a6f1fae5f98_14 e
example : tests check_4a6f1fae5f98_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十六条（节选）　建立省、州和相关县与中国科学院、国家天文台、射电望远镜管理单位共同参与的电磁环境安全保障机制，协调解决涉及射电望远镜电磁环境安全保障的重大事项。
指定主体共同办理的核对
-/
def check_930d5c4b7697_16 : Rule :=
  ⟨"建立省、州和相关县与中国科学院、国家天文台、射电望远镜管理单位", "建立省、州和相关县与中国科学院、国家天文台、射电望远镜管理单位", "共同参与的电磁环境安全保障机制，协调解决涉及射电望远镜电磁环境安全保障的重大事项", .coordination⟩
theorem rule_930d5c4b7697_16 (e : Evidence) :
    completed check_930d5c4b7697_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_930d5c4b7697_16.scope = .yes ∧
    e.identity check_930d5c4b7697_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_930d5c4b7697_16.office check_930d5c4b7697_16.task = .yes ∧
    e.recorded check_930d5c4b7697_16.office check_930d5c4b7697_16.task = .yes ∧ routeCheck check_930d5c4b7697_16.route e = .yes :=
  completed_iff check_930d5c4b7697_16 e
example : tests check_930d5c4b7697_16 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第二十三条（节选）　生产地点跨县级以上行政区域的，其林木种苗的生产经营许可证，由共同上一级人民政府林业主管部门核发。
指定主体实际经办的核对
-/
def check_bf9b91065aed_23 : Rule :=
  ⟨"生产地点跨县级以上行政区域的，其林木种苗的生产经营许可证，由", "共同上一级人民政府林业主管部门", "核发", .routine⟩
theorem rule_bf9b91065aed_23 (e : Evidence) :
    completed check_bf9b91065aed_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_bf9b91065aed_23.scope = .yes ∧
    e.identity check_bf9b91065aed_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bf9b91065aed_23.office check_bf9b91065aed_23.task = .yes ∧
    e.recorded check_bf9b91065aed_23.office check_bf9b91065aed_23.task = .yes ∧ routeCheck check_bf9b91065aed_23.route e = .yes :=
  completed_iff check_bf9b91065aed_23 e
example : tests check_bf9b91065aed_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十条（节选）　省级重要湿地的认定，由省人民政府林业主管部门会同有关部门根据省级重要湿地条件和湿地资源状况提出，组织省湿地保护专家组论证后报省人民政府批准公布，并向国务院林业草原主管部门备案。
指定主体共同办理的核对
-/
def check_e9596a42e5c3_10 : Rule :=
  ⟨"省级重要湿地的认定，由", "省人民政府林业主管部门", "会同有关部门根据省级重要湿地条件和湿地资源状况提出，组织省湿地保护专家组论证后报省人民政府批准公布，并向国务院林业草原主管部门备案", .coordination⟩
theorem rule_e9596a42e5c3_10 (e : Evidence) :
    completed check_e9596a42e5c3_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_e9596a42e5c3_10.scope = .yes ∧
    e.identity check_e9596a42e5c3_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e9596a42e5c3_10.office check_e9596a42e5c3_10.task = .yes ∧
    e.recorded check_e9596a42e5c3_10.office check_e9596a42e5c3_10.task = .yes ∧ routeCheck check_e9596a42e5c3_10.route e = .yes :=
  completed_iff check_e9596a42e5c3_10 e
example : tests check_e9596a42e5c3_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十二条（节选）　具体工作由省人民政府林业行政主管部门负责。
指定主体实际经办的核对
-/
def check_e9596a42e5c3_12 : Rule :=
  ⟨"具体工作由", "省人民政府林业行政主管部门", "负责", .routine⟩
theorem rule_e9596a42e5c3_12 (e : Evidence) :
    completed check_e9596a42e5c3_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_e9596a42e5c3_12.scope = .yes ∧
    e.identity check_e9596a42e5c3_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e9596a42e5c3_12.office check_e9596a42e5c3_12.task = .yes ∧
    e.recorded check_e9596a42e5c3_12.office check_e9596a42e5c3_12.task = .yes ∧ routeCheck check_e9596a42e5c3_12.route e = .yes :=
  completed_iff check_e9596a42e5c3_12 e
example : tests check_e9596a42e5c3_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第六条（节选）　发展改革、工业和信息化、财政、生态环境、住房城乡建设、交通运输、水利、农业农村、国资、林业、气象、地震等部门依法在各自职责范围内做好管道建设和保护的相关工作。
指定主体实际经办的核对
-/
def check_6e85c9b5517a_6 : Rule :=
  ⟨"发展改革、工业和信息化、财政、生态环境、住房城乡建设、交通运输、水利、农业农村、国资、林业、气象、地震等部门", "发展改革、工业和信息化、财政、生态环境、住房城乡建设、交通运输、水利、农业农村、国资、林业、气象、地震等部门", "依法在各自职责范围内做好管道建设和保护的相关工作", .routine⟩
theorem rule_6e85c9b5517a_6 (e : Evidence) :
    completed check_6e85c9b5517a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6e85c9b5517a_6.scope = .yes ∧
    e.identity check_6e85c9b5517a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6e85c9b5517a_6.office check_6e85c9b5517a_6.task = .yes ∧
    e.recorded check_6e85c9b5517a_6.office check_6e85c9b5517a_6.task = .yes ∧ routeCheck check_6e85c9b5517a_6.route e = .yes :=
  completed_iff check_6e85c9b5517a_6 e
example : tests check_6e85c9b5517a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第四十三条（节选）　省人民政府自然资源主管部门会同发展改革、财政、工业和信息化、能源等部门，定期开展战略性矿产资源开发利用水平调查评价，动态掌握战略性矿产资源储备和利用情况。
指定主体共同办理的核对
-/
def check_7d8b127ab40a_43 : Rule :=
  ⟨"省人民政府自然资源主管部门", "省人民政府自然资源主管部门", "会同发展改革、财政、工业和信息化、能源等部门，定期开展战略性矿产资源开发利用水平调查评价，动态掌握战略性矿产资源储备和利用情况", .coordination⟩
theorem rule_7d8b127ab40a_43 (e : Evidence) :
    completed check_7d8b127ab40a_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_7d8b127ab40a_43.scope = .yes ∧
    e.identity check_7d8b127ab40a_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7d8b127ab40a_43.office check_7d8b127ab40a_43.task = .yes ∧
    e.recorded check_7d8b127ab40a_43.office check_7d8b127ab40a_43.task = .yes ∧ routeCheck check_7d8b127ab40a_43.route e = .yes :=
  completed_iff check_7d8b127ab40a_43 e
example : tests check_7d8b127ab40a_43 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第十一条（节选）　省人民政府发展改革部门会同标准化行政主管部门，根据法律、法规和国家有关标准，组织制定本省社会信用信息记录、归集、保存、共享、公开、修复、分类等标准和规范。
指定主体共同办理的核对
-/
def check_12718b360098_11 : Rule :=
  ⟨"省人民政府发展改革部门", "省人民政府发展改革部门", "会同标准化行政主管部门，根据法律、法规和国家有关标准，组织制定本省社会信用信息记录、归集、保存、共享、公开、修复、分类等标准和规范", .coordination⟩
theorem rule_12718b360098_11 (e : Evidence) :
    completed check_12718b360098_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_12718b360098_11.scope = .yes ∧
    e.identity check_12718b360098_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_12718b360098_11.office check_12718b360098_11.task = .yes ∧
    e.recorded check_12718b360098_11.office check_12718b360098_11.task = .yes ∧ routeCheck check_12718b360098_11.route e = .yes :=
  completed_iff check_12718b360098_11 e
example : tests check_12718b360098_11 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十六条（节选）　法人和非法人组织社会信用信息的归集以统一社会信用代码作为关联匹配的唯一标识。
指定主体实际经办的核对
-/
def check_12718b360098_36 : Rule :=
  ⟨"法人和非法人", "法人和非法人", "组织社会信用信息的归集以统一社会信用代码作为关联匹配的唯一标识", .routine⟩
theorem rule_12718b360098_36 (e : Evidence) :
    completed check_12718b360098_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_12718b360098_36.scope = .yes ∧
    e.identity check_12718b360098_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_12718b360098_36.office check_12718b360098_36.task = .yes ∧
    e.recorded check_12718b360098_36.office check_12718b360098_36.task = .yes ∧ routeCheck check_12718b360098_36.route e = .yes :=
  completed_iff check_12718b360098_36 e
example : tests check_12718b360098_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第四十条（节选）　检察机关依法在红色资源保护传承利用工作中开展公益诉讼。
指定主体实际经办的核对
-/
def check_de3c6091d0b1_40 : Rule :=
  ⟨"检察机关", "检察机关", "依法在红色资源保护传承利用工作中开展公益诉讼", .routine⟩
theorem rule_de3c6091d0b1_40 (e : Evidence) :
    completed check_de3c6091d0b1_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_de3c6091d0b1_40.scope = .yes ∧
    e.identity check_de3c6091d0b1_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_de3c6091d0b1_40.office check_de3c6091d0b1_40.task = .yes ∧
    e.recorded check_de3c6091d0b1_40.office check_de3c6091d0b1_40.task = .yes ∧ routeCheck check_de3c6091d0b1_40.route e = .yes :=
  completed_iff check_de3c6091d0b1_40 e
example : tests check_de3c6091d0b1_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十六条（节选）　省、市州人民政府节能主管部门会同同级有关部门按年度对重点用能单位节能目标完成情况进行分级考核，将考核结果报同级人民政府并予以公告。
指定主体共同办理的核对
-/
def check_ff441e9bcb99_36 : Rule :=
  ⟨"省、市州人民政府节能主管部门", "省、市州人民政府节能主管部门", "会同同级有关部门按年度对重点用能单位节能目标完成情况进行分级考核，将考核结果报同级人民政府并予以公告", .coordination⟩
theorem rule_ff441e9bcb99_36 (e : Evidence) :
    completed check_ff441e9bcb99_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff441e9bcb99_36.scope = .yes ∧
    e.identity check_ff441e9bcb99_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff441e9bcb99_36.office check_ff441e9bcb99_36.task = .yes ∧
    e.recorded check_ff441e9bcb99_36.office check_ff441e9bcb99_36.task = .yes ∧ routeCheck check_ff441e9bcb99_36.route e = .yes :=
  completed_iff check_ff441e9bcb99_36 e
example : tests check_ff441e9bcb99_36 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第十六条（节选）　县级人民政府对在本行政区域内有一定影响的见义勇为人员，授予“见义勇为先进个人”称号，并颁发荣誉证书，给予物质奖励。
指定主体实际经办的核对
-/
def check_fd11b7e61055_16 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "对在本行政区域内有一定影响的见义勇为人员，授予“见义勇为先进个人”称号，并颁发荣誉证书，给予物质奖励", .routine⟩
theorem rule_fd11b7e61055_16 (e : Evidence) :
    completed check_fd11b7e61055_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_fd11b7e61055_16.scope = .yes ∧
    e.identity check_fd11b7e61055_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fd11b7e61055_16.office check_fd11b7e61055_16.task = .yes ∧
    e.recorded check_fd11b7e61055_16.office check_fd11b7e61055_16.task = .yes ∧ routeCheck check_fd11b7e61055_16.route e = .yes :=
  completed_iff check_fd11b7e61055_16 e
example : tests check_fd11b7e61055_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第三条（节选）　省市场监督管理部门对全省计量活动实施统一监督管理。
指定主体实际经办的核对
-/
def check_ecb8dece76b6_3 : Rule :=
  ⟨"省市场监督管理部门", "省市场监督管理部门", "对全省计量活动实施统一监督管理", .routine⟩
theorem rule_ecb8dece76b6_3 (e : Evidence) :
    completed check_ecb8dece76b6_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_ecb8dece76b6_3.scope = .yes ∧
    e.identity check_ecb8dece76b6_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ecb8dece76b6_3.office check_ecb8dece76b6_3.task = .yes ∧
    e.recorded check_ecb8dece76b6_3.office check_ecb8dece76b6_3.task = .yes ∧ routeCheck check_ecb8dece76b6_3.route e = .yes :=
  completed_iff check_ecb8dece76b6_3 e
example : tests check_ecb8dece76b6_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第五条（节选）　乡镇人民代表大会对本级预算、决算进行监督。
指定主体实际经办的核对
-/
def check_143ab9313683_5 : Rule :=
  ⟨"乡镇人民代表大会", "乡镇人民代表大会", "对本级预算、决算进行监督", .routine⟩
theorem rule_143ab9313683_5 (e : Evidence) :
    completed check_143ab9313683_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_143ab9313683_5.scope = .yes ∧
    e.identity check_143ab9313683_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_143ab9313683_5.office check_143ab9313683_5.task = .yes ∧
    e.recorded check_143ab9313683_5.office check_143ab9313683_5.task = .yes ∧ routeCheck check_143ab9313683_5.route e = .yes :=
  completed_iff check_143ab9313683_5 e
example : tests check_143ab9313683_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第六条（节选）　市场监督管理部门承担食品生产经营、食用农产品市场销售、食品相关产品生产活动等监督管理职责。
指定主体实际经办的核对
-/
def check_fe71c29d6ed8_6 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "承担食品生产经营、食用农产品市场销售、食品相关产品生产活动等监督管理职责", .routine⟩
theorem rule_fe71c29d6ed8_6 (e : Evidence) :
    completed check_fe71c29d6ed8_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_fe71c29d6ed8_6.scope = .yes ∧
    e.identity check_fe71c29d6ed8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fe71c29d6ed8_6.office check_fe71c29d6ed8_6.task = .yes ∧
    e.recorded check_fe71c29d6ed8_6.office check_fe71c29d6ed8_6.task = .yes ∧ routeCheck check_fe71c29d6ed8_6.route e = .yes :=
  completed_iff check_fe71c29d6ed8_6 e
example : tests check_fe71c29d6ed8_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第三十七条（节选）　省人民政府市场监督管理部门编制食品生产加工小作坊食品生产登记分类目录，实行动态调整，并向社会公布。
指定主体实际经办的核对
-/
def check_fe71c29d6ed8_37 : Rule :=
  ⟨"省人民政府市场监督管理部门", "省人民政府市场监督管理部门", "编制食品生产加工小作坊食品生产登记分类目录，实行动态调整，并向社会公布", .routine⟩
theorem rule_fe71c29d6ed8_37 (e : Evidence) :
    completed check_fe71c29d6ed8_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_fe71c29d6ed8_37.scope = .yes ∧
    e.identity check_fe71c29d6ed8_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fe71c29d6ed8_37.office check_fe71c29d6ed8_37.task = .yes ∧
    e.recorded check_fe71c29d6ed8_37.office check_fe71c29d6ed8_37.task = .yes ∧ routeCheck check_fe71c29d6ed8_37.route e = .yes :=
  completed_iff check_fe71c29d6ed8_37 e
example : tests check_fe71c29d6ed8_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
