import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第七十二条（节选）　代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言顺序。
明列经办方与办理记录
-/
def check_7de648ef3620_72 : Rule :=
  ⟨"代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，", "大会", .listed, "执行主席安排发言顺序"⟩
theorem rule_7de648ef3620_72 (e : Evidence) :
    recorded check_7de648ef3620_72 e = true ↔ e.inScope check_7de648ef3620_72.context = true ∧
      e.sameMatter = true ∧ required check_7de648ef3620_72 e :=
  recorded_iff check_7de648ef3620_72 e
example : tests check_7de648ef3620_72 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第四十八条（节选）　区和乡镇人民代表大会代表由区和乡镇人民代表大会发给代表证。
明列经办方与办理记录
-/
def check_c4eb1675a11e_48 : Rule :=
  ⟨"区和乡镇人民代表大会代表", "区和乡镇人民代表大会", .listed, "发给代表证"⟩
theorem rule_c4eb1675a11e_48 (e : Evidence) :
    recorded check_c4eb1675a11e_48 e = true ↔ e.inScope check_c4eb1675a11e_48.context = true ∧
      e.sameMatter = true ∧ required check_c4eb1675a11e_48 e :=
  recorded_iff check_c4eb1675a11e_48 e
example : tests check_c4eb1675a11e_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第六十五条（节选）　违反本条例规定，未经法定程序擅自改变学前教育与托育服务设施建设用地用途，或者建设单位未按照核准的规划要求配套建设幼儿园及其托班的，由规划资源部门依法处理。
明列经办方与办理记录
-/
def check_c1af9d7fab8a_65 : Rule :=
  ⟨"违反本条例规定，未经法定程序擅自改变学前教育与托育服务设施建设用地用途，或者建设单位未按照核准的规划要求配套建设幼儿园及其托班的，", "规划资源部门", .listed, "依法处理"⟩
theorem rule_c1af9d7fab8a_65 (e : Evidence) :
    recorded check_c1af9d7fab8a_65 e = true ↔ e.inScope check_c1af9d7fab8a_65.context = true ∧
      e.sameMatter = true ∧ required check_c1af9d7fab8a_65 e :=
  recorded_iff check_c1af9d7fab8a_65 e
example : tests check_c1af9d7fab8a_65 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第三十三条（节选）　以志愿服务名义进行营利性活动以及违反本条例规定的其他行为，由民政、市场监管等部门依法查处，并按照规定将相关信息向市公共信用信息服务平台归集。
明列经办方与办理记录
-/
def check_bfa4b7a34e12_33 : Rule :=
  ⟨"以志愿服务名义进行营利性活动以及违反本条例规定的其他行为，", "民政、市场监管等部门", .listed, "依法查处，并按照规定将相关信息向市公共信用信息服务平台归集"⟩
theorem rule_bfa4b7a34e12_33 (e : Evidence) :
    recorded check_bfa4b7a34e12_33 e = true ↔ e.inScope check_bfa4b7a34e12_33.context = true ∧
      e.sameMatter = true ∧ required check_bfa4b7a34e12_33 e :=
  recorded_iff check_bfa4b7a34e12_33 e
example : tests check_bfa4b7a34e12_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第二十二条（节选）　执法执勤用车编制核定、配备管理的具体办法，由市财政部门会同有关部门制定。
牵头方与会同方的同案记录
-/
def check_374ee63cd649_22 : Rule :=
  ⟨"执法执勤用车编制核定、配备管理的具体办法，", "市财政部门", .joined "有关部门", "制定"⟩
theorem rule_374ee63cd649_22 (e : Evidence) :
    recorded check_374ee63cd649_22 e = true ↔ e.inScope check_374ee63cd649_22.context = true ∧
      e.sameMatter = true ∧ required check_374ee63cd649_22 e :=
  recorded_iff check_374ee63cd649_22 e
example : tests check_374ee63cd649_22 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第二十八条（节选）　村民委员会成员要求辞去职务的，应当以书面形式向村民会议或者村民代表会议提出，由村民会议或者村民代表会议讨论决定。
备选经办方的同案记录
-/
def check_c9dfe2428413_28 : Rule :=
  ⟨"村民委员会成员要求辞去职务的，应当以书面形式向村民会议或者村民代表会议提出，", "村民会议", .either "村民代表会议", "讨论决定"⟩
theorem rule_c9dfe2428413_28 (e : Evidence) :
    recorded check_c9dfe2428413_28 e = true ↔ e.inScope check_c9dfe2428413_28.context = true ∧
      e.sameMatter = true ∧ required check_c9dfe2428413_28 e :=
  recorded_iff check_c9dfe2428413_28 e
example : tests check_c9dfe2428413_28 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第六十七条（节选）　单位或者个人违反本条例第二十二条第三款规定，未经工商行政管理部门或者民政部门登记，擅自开展心理咨询服务的，由工商行政管理部门或者民政部门依法处理。
备选经办方的同案记录
-/
def check_fa1fa3a5574d_67 : Rule :=
  ⟨"单位或者个人违反本条例第二十二条第三款规定，未经工商行政管理部门或者民政部门登记，擅自开展心理咨询服务的，", "工商行政管理部门", .either "民政部门", "依法处理"⟩
theorem rule_fa1fa3a5574d_67 (e : Evidence) :
    recorded check_fa1fa3a5574d_67 e = true ↔ e.inScope check_fa1fa3a5574d_67.context = true ∧
      e.sameMatter = true ∧ required check_fa1fa3a5574d_67 e :=
  recorded_iff check_fa1fa3a5574d_67 e
example : tests check_fa1fa3a5574d_67 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第十一条（节选）　执行委员会是理事会的常设执行机构，人员组成由理事会决定，主持红十字会日常工作，向理事会负责并报告工作。
明列经办方与办理记录
-/
def check_ed8919f13dc8_11 : Rule :=
  ⟨"执行委员会是理事会的常设执行机构，人员组成", "理事会", .listed, "决定，主持红十字会日常工作，向理事会负责并报告工作"⟩
theorem rule_ed8919f13dc8_11 (e : Evidence) :
    recorded check_ed8919f13dc8_11 e = true ↔ e.inScope check_ed8919f13dc8_11.context = true ∧
      e.sameMatter = true ∧ required check_ed8919f13dc8_11 e :=
  recorded_iff check_ed8919f13dc8_11 e
example : tests check_ed8919f13dc8_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第十三条（节选）　市、区、乡镇、街道红十字会可以设名誉会长和名誉副会长，由同级红十字会理事会依照章程聘请。
明列经办方与办理记录
-/
def check_ed8919f13dc8_13 : Rule :=
  ⟨"市、区、乡镇、街道红十字会可以设名誉会长和名誉副会长，", "同级红十字会理事会", .listed, "依照章程聘请"⟩
theorem rule_ed8919f13dc8_13 (e : Evidence) :
    recorded check_ed8919f13dc8_13 e = true ↔ e.inScope check_ed8919f13dc8_13.context = true ∧
      e.sameMatter = true ∧ required check_ed8919f13dc8_13 e :=
  recorded_iff check_ed8919f13dc8_13 e
example : tests check_ed8919f13dc8_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十条（节选）　违反本条例第十五条第一款或者第十七条第一款、第二款规定，建设单位未按建设工程规划许可要求进行绿化建设的，由规划管理部门按照有关规定处理。
明列经办方与办理记录
-/
def check_56ed3d6c96c9_40 : Rule :=
  ⟨"违反本条例第十五条第一款或者第十七条第一款、第二款规定，建设单位未按建设工程规划许可要求进行绿化建设的，", "规划管理部门", .listed, "按照有关规定处理"⟩
theorem rule_56ed3d6c96c9_40 (e : Evidence) :
    recorded check_56ed3d6c96c9_40 e = true ↔ e.inScope check_56ed3d6c96c9_40.context = true ∧
      e.sameMatter = true ∧ required check_56ed3d6c96c9_40 e :=
  recorded_iff check_56ed3d6c96c9_40 e
example : tests check_56ed3d6c96c9_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十六条（节选）　违反本条例第十八条、第十九条、第二十条第一款规定的，由建设行政主管部门按照有关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_56ed3d6c96c9_46 : Rule :=
  ⟨"违反本条例第十八条、第十九条、第二十条第一款规定的，", "建设行政主管部门", .listed, "按照有关法律、法规的规定处理"⟩
theorem rule_56ed3d6c96c9_46 (e : Evidence) :
    recorded check_56ed3d6c96c9_46 e = true ↔ e.inScope check_56ed3d6c96c9_46.context = true ∧
      e.sameMatter = true ∧ required check_56ed3d6c96c9_46 e :=
  recorded_iff check_56ed3d6c96c9_46 e
example : tests check_56ed3d6c96c9_46 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第四十一条（节选）　违反本条例第十条规定，生产、销售不符合国家标准的非机动车或者电动自行车蓄电池、充电器等产品的，由市场监管部门按照《中华人民共和国产品质量法》《上海市产品质量条例》的有关规定处理。
明列经办方与办理记录
-/
def check_6ce655c35f24_41 : Rule :=
  ⟨"违反本条例第十条规定，生产、销售不符合国家标准的非机动车或者电动自行车蓄电池、充电器等产品的，", "市场监管部门", .listed, "按照《中华人民共和国产品质量法》《上海市产品质量条例》的有关规定处理"⟩
theorem rule_6ce655c35f24_41 (e : Evidence) :
    recorded check_6ce655c35f24_41 e = true ↔ e.inScope check_6ce655c35f24_41.context = true ∧
      e.sameMatter = true ∧ required check_6ce655c35f24_41 e :=
  recorded_iff check_6ce655c35f24_41 e
example : tests check_6ce655c35f24_41 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十二条（节选）　对依法查处的禁止经营的音像制品，由市出版主管部门统一销毁。
明列经办方与办理记录
-/
def check_1b77d9107148_32 : Rule :=
  ⟨"对依法查处的禁止经营的音像制品，", "市出版主管部门", .listed, "统一销毁"⟩
theorem rule_1b77d9107148_32 (e : Evidence) :
    recorded check_1b77d9107148_32 e = true ↔ e.inScope check_1b77d9107148_32.context = true ∧
      e.sameMatter = true ∧ required check_1b77d9107148_32 e :=
  recorded_iff check_1b77d9107148_32 e
example : tests check_1b77d9107148_32 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
