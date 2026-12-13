import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第五十一条（节选）　违反本实施办法规定的其他行为，由有关部门依照相关法律、法规处理。
明列经办方与办理记录
-/
def check_2767d51d3de0_51 : Rule :=
  ⟨"违反本实施办法规定的其他行为，", "有关部门", .listed, "依照相关法律、法规处理"⟩
theorem rule_2767d51d3de0_51 (e : Evidence) :
    recorded check_2767d51d3de0_51 e = true ↔ e.inScope check_2767d51d3de0_51.context = true ∧
      e.sameMatter = true ∧ required check_2767d51d3de0_51 e :=
  recorded_iff check_2767d51d3de0_51 e
example : tests check_2767d51d3de0_51 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十三条（节选）　选举结果由选举领导小组宣布，报县（市、区）人民政府备案。
明列经办方与办理记录
-/
def check_28a1b24ab163_23 : Rule :=
  ⟨"选举结果", "选举领导小组", .listed, "宣布，报县（市、区）人民政府备案"⟩
theorem rule_28a1b24ab163_23 (e : Evidence) :
    recorded check_28a1b24ab163_23 e = true ↔ e.inScope check_28a1b24ab163_23.context = true ∧
      e.sameMatter = true ∧ required check_28a1b24ab163_23 e :=
  recorded_iff check_28a1b24ab163_23 e
example : tests check_28a1b24ab163_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十三条（节选）　历史文化街区、村镇，未按规划保护，其布局、环境、历史风貌遭到严重破坏，丧失原评定条件的，由省建设行政主管部门会同省文物行政主管部门审核，报省人民政府核准，撤销其历史文化街区、村镇的称号，并予以公告。
牵头方与会同方的同案记录
-/
def check_3c5f79f45f1b_13 : Rule :=
  ⟨"历史文化街区、村镇，未按规划保护，其布局、环境、历史风貌遭到严重破坏，丧失原评定条件的，", "省建设行政主管部门", .joined "省文物行政主管部门", "审核，报省人民政府核准，撤销其历史文化街区、村镇的称号，并予以公告"⟩
theorem rule_3c5f79f45f1b_13 (e : Evidence) :
    recorded check_3c5f79f45f1b_13 e = true ↔ e.inScope check_3c5f79f45f1b_13.context = true ∧
      e.sameMatter = true ∧ required check_3c5f79f45f1b_13 e :=
  recorded_iff check_3c5f79f45f1b_13 e
example : tests check_3c5f79f45f1b_13 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三十六条（节选）　村民小组会议的决定与村民会议或者村民代表会议的决定相抵触的，由村民委员会责令改正。
明列经办方与办理记录
-/
def check_e485c6895669_36 : Rule :=
  ⟨"村民小组会议的决定与村民会议或者村民代表会议的决定相抵触的，", "村民委员会", .listed, "责令改正"⟩
theorem rule_e485c6895669_36 (e : Evidence) :
    recorded check_e485c6895669_36 e = true ↔ e.inScope check_e485c6895669_36.context = true ∧
      e.sameMatter = true ∧ required check_e485c6895669_36 e :=
  recorded_iff check_e485c6895669_36 e
example : tests check_e485c6895669_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十七条（节选）　继续教育基地的教学质量达不到规定要求的，由有关行政部门责令其限期整改。
明列经办方与办理记录
-/
def check_0330694142d5_17 : Rule :=
  ⟨"继续教育基地的教学质量达不到规定要求的，", "有关行政部门", .listed, "责令其限期整改"⟩
theorem rule_0330694142d5_17 (e : Evidence) :
    recorded check_0330694142d5_17 e = true ↔ e.inScope check_0330694142d5_17.context = true ∧
      e.sameMatter = true ∧ required check_0330694142d5_17 e :=
  recorded_iff check_0330694142d5_17 e
example : tests check_0330694142d5_17 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十一条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院以及设区的市和自治州人民代表大会常务委员会认为省、设区的市、自治州人民政府制定的规章同宪法、法律、行政法规和本省的地方性法规的规定相抵触，或者存在其他合法性问题的，可以向省人民代表大会常务委员会书面提出进行审查的要求，由省人民代表大会有关的专门委员会和常务委员会工作机构进行审查、提出意见。
明列经办方与办理记录
-/
def check_1760ab9b4aa8_71 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院以及设区的市和自治州人民代表大会常务委员会认为省、设区的市、自治州人民政府制定的规章同宪法、法律、行政法规和本省的地方性法规的规定相抵触，或者存在其他合法性问题的，可以向省人民代表大会常务委员会书面提出进行审查的要求，", "省人民代表大会有关的专门委员会和常务委员会工作机构", .listed, "进行审查、提出意见"⟩
theorem rule_1760ab9b4aa8_71 (e : Evidence) :
    recorded check_1760ab9b4aa8_71 e = true ↔ e.inScope check_1760ab9b4aa8_71.context = true ∧
      e.sameMatter = true ∧ required check_1760ab9b4aa8_71 e :=
  recorded_iff check_1760ab9b4aa8_71 e
example : tests check_1760ab9b4aa8_71 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第二十一条（节选）　市、州和县（市、区）人民代表大会常务委员会讨论、决定本行政区域内的重大事项可以参照本规定，结合地方实际，由本级人民代表大会常务委员会作出规定。
明列经办方与办理记录
-/
def check_efa39aeb7dc5_21 : Rule :=
  ⟨"市、州和县（市、区）人民代表大会常务委员会讨论、决定本行政区域内的重大事项可以参照本规定，结合地方实际，", "本级人民代表大会常务委员会", .listed, "作出规定"⟩
theorem rule_efa39aeb7dc5_21 (e : Evidence) :
    recorded check_efa39aeb7dc5_21 e = true ↔ e.inScope check_efa39aeb7dc5_21.context = true ∧
      e.sameMatter = true ∧ required check_efa39aeb7dc5_21 e :=
  recorded_iff check_efa39aeb7dc5_21 e
example : tests check_efa39aeb7dc5_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第四十九条（节选）　实施阶梯式计量水价的具体办法由县级以上地方人民政府依照本条例第四十二条规定，结合本地实际情况制定。
明列经办方与办理记录
-/
def check_c9d1e62c7bd2_49 : Rule :=
  ⟨"实施阶梯式计量水价的具体办法", "县级以上地方人民政府", .listed, "依照本条例第四十二条规定，结合本地实际情况制定"⟩
theorem rule_c9d1e62c7bd2_49 (e : Evidence) :
    recorded check_c9d1e62c7bd2_49 e = true ↔ e.inScope check_c9d1e62c7bd2_49.context = true ∧
      e.sameMatter = true ∧ required check_c9d1e62c7bd2_49 e :=
  recorded_iff check_c9d1e62c7bd2_49 e
example : tests check_c9d1e62c7bd2_49 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第九条（节选）　地方各级应当成立居民委员会换届选举工作指导小组，负责组织实施本行政区域内居民委员会的换届选举工作，其成员由同级有关部门和单位负责人组成。
明列经办方与办理记录
-/
def check_460ad363fe79_9 : Rule :=
  ⟨"地方各级应当成立居民委员会换届选举工作指导小组，负责组织实施本行政区域内居民委员会的换届选举工作，其成员", "同级有关部门和单位", .listed, "负责人组成"⟩
theorem rule_460ad363fe79_9 (e : Evidence) :
    recorded check_460ad363fe79_9 e = true ↔ e.inScope check_460ad363fe79_9.context = true ∧
      e.sameMatter = true ∧ required check_460ad363fe79_9 e :=
  recorded_iff check_460ad363fe79_9 e
example : tests check_460ad363fe79_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第二十七条（节选）　（二）自建的排水设施和其连接城镇公共排水管网的支管范围内的设施由产权所有人负责。
明列经办方与办理记录
-/
def check_54a1352e089c_27 : Rule :=
  ⟨"（二）自建的排水设施和其连接城镇公共排水管网的支管范围内的设施", "产权所有人", .listed, "负责"⟩
theorem rule_54a1352e089c_27 (e : Evidence) :
    recorded check_54a1352e089c_27 e = true ↔ e.inScope check_54a1352e089c_27.context = true ∧
      e.sameMatter = true ∧ required check_54a1352e089c_27 e :=
  recorded_iff check_54a1352e089c_27 e
example : tests check_54a1352e089c_27 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第二十九条（节选）　社会中介机构和专业技术人员参与政府投资建设项目审计工作，出具虚假审计结果，隐瞒审计中发现的违法、违规问题，或者有其他违法、违规行为的，由审计机关移送有关部门依法处理。
明列经办方与办理记录
-/
def check_cf9894ad5548_29 : Rule :=
  ⟨"社会中介机构和专业技术人员参与政府投资建设项目审计工作，出具虚假审计结果，隐瞒审计中发现的违法、违规问题，或者有其他违法、违规行为的，", "审计机关", .listed, "移送有关部门依法处理"⟩
theorem rule_cf9894ad5548_29 (e : Evidence) :
    recorded check_cf9894ad5548_29 e = true ↔ e.inScope check_cf9894ad5548_29.context = true ∧
      e.sameMatter = true ∧ required check_cf9894ad5548_29 e :=
  recorded_iff check_cf9894ad5548_29 e
example : tests check_cf9894ad5548_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第九条（节选）　地方各级应当成立村民委员会换届选举工作指导小组，负责组织实施本行政区域内村民委员会的换届选举工作，其成员由同级有关部门和单位负责人组成。
明列经办方与办理记录
-/
def check_68b2532774be_9 : Rule :=
  ⟨"地方各级应当成立村民委员会换届选举工作指导小组，负责组织实施本行政区域内村民委员会的换届选举工作，其成员", "同级有关部门和单位", .listed, "负责人组成"⟩
theorem rule_68b2532774be_9 (e : Evidence) :
    recorded check_68b2532774be_9 e = true ↔ e.inScope check_68b2532774be_9.context = true ∧
      e.sameMatter = true ∧ required check_68b2532774be_9 e :=
  recorded_iff check_68b2532774be_9 e
example : tests check_68b2532774be_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第四十六条（节选）　违反本条例规定，乱堆垃圾、粪便、杂物，影响村容镇貌和环境卫生的，由乡级人民政府责令停止侵害、恢复原状。
明列经办方与办理记录
-/
def check_2ae89507143a_46 : Rule :=
  ⟨"违反本条例规定，乱堆垃圾、粪便、杂物，影响村容镇貌和环境卫生的，", "乡级人民政府", .listed, "责令停止侵害、恢复原状"⟩
theorem rule_2ae89507143a_46 (e : Evidence) :
    recorded check_2ae89507143a_46 e = true ↔ e.inScope check_2ae89507143a_46.context = true ∧
      e.sameMatter = true ∧ required check_2ae89507143a_46 e :=
  recorded_iff check_2ae89507143a_46 e
example : tests check_2ae89507143a_46 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第十条（节选）　民用机场新建、扩建公告发布后，在民用机场净空保护区域内出现的本条例第八条第（一）、（二）、（三）、（四）、（五）项所列的障碍物，由县级以上人民政府责令清除。
明列经办方与办理记录
-/
def check_1547c0c6a78f_10 : Rule :=
  ⟨"民用机场新建、扩建公告发布后，在民用机场净空保护区域内出现的本条例第八条第（一）、（二）、（三）、（四）、（五）项所列的障碍物，", "县级以上人民政府", .listed, "责令清除"⟩
theorem rule_1547c0c6a78f_10 (e : Evidence) :
    recorded check_1547c0c6a78f_10 e = true ↔ e.inScope check_1547c0c6a78f_10.context = true ∧
      e.sameMatter = true ∧ required check_1547c0c6a78f_10 e :=
  recorded_iff check_1547c0c6a78f_10 e
example : tests check_1547c0c6a78f_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第六十六条（节选）　具体办法由省人民政府组织制定。
明列经办方与办理记录
-/
def check_f0d06874fe7c_66 : Rule :=
  ⟨"具体办法", "省人民政府", .listed, "组织制定"⟩
theorem rule_f0d06874fe7c_66 (e : Evidence) :
    recorded check_f0d06874fe7c_66 e = true ↔ e.inScope check_f0d06874fe7c_66.context = true ∧
      e.sameMatter = true ∧ required check_f0d06874fe7c_66 e :=
  recorded_iff check_f0d06874fe7c_66 e
example : tests check_f0d06874fe7c_66 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第四十三条（节选）　邮政企业及其从业人员，违反本条例第二十九条规定的，由有关行政主管部门依照相关法律、法规的规定进行处理。
明列经办方与办理记录
-/
def check_128215ca4c03_43 : Rule :=
  ⟨"邮政企业及其从业人员，违反本条例第二十九条规定的，", "有关行政主管部门", .listed, "依照相关法律、法规的规定进行处理"⟩
theorem rule_128215ca4c03_43 (e : Evidence) :
    recorded check_128215ca4c03_43 e = true ↔ e.inScope check_128215ca4c03_43.context = true ∧
      e.sameMatter = true ∧ required check_128215ca4c03_43 e :=
  recorded_iff check_128215ca4c03_43 e
example : tests check_128215ca4c03_43 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
