import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第二条（节选）　本条例所称的中等职业教育是指本市所属就业前的中等专业教育、中等技工教育和职业高中教育。
本法规术语与完整定义的双向比对
-/
def check_a89cd1c9031c_2 : Rule :=
  ⟨"中等职业教育", "本市所属就业前的中等专业教育、中等技工教育和职业高中教育"⟩
theorem rule_a89cd1c9031c_2 (e : Review) :
    assess check_a89cd1c9031c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a89cd1c9031c_2.term = .yes ∧
      ((e.description check_a89cd1c9031c_2.meaning = .yes ∧ e.usage check_a89cd1c9031c_2.term = .no) ∨
       (e.description check_a89cd1c9031c_2.meaning = .no ∧ e.usage check_a89cd1c9031c_2.term = .yes)) :=
  conflict_iff check_a89cd1c9031c_2 e
example : tests check_a89cd1c9031c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三条（节选）　本条例所称的学校，是指国家或者社会力量举办的全日制中小学校、高等学校、特殊教育学校、各类中等职业学校等。
本法规术语与完整定义的双向比对
-/
def check_d0bbd11e06a9_3 : Rule :=
  ⟨"学校", "国家或者社会力量举办的全日制中小学校、高等学校、特殊教育学校、各类中等职业学校等"⟩
theorem rule_d0bbd11e06a9_3 (e : Review) :
    assess check_d0bbd11e06a9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d0bbd11e06a9_3.term = .yes ∧
      ((e.description check_d0bbd11e06a9_3.meaning = .yes ∧ e.usage check_d0bbd11e06a9_3.term = .no) ∨
       (e.description check_d0bbd11e06a9_3.meaning = .no ∧ e.usage check_d0bbd11e06a9_3.term = .yes)) :=
  conflict_iff check_d0bbd11e06a9_3 e
example : tests check_d0bbd11e06a9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第三条（节选）　本条例所称慈城古县城的保护范围，是指位于江北区慈城镇的原古城区（护城河以内）和慈湖及其周边地区。
本法规术语与完整定义的双向比对
-/
def check_8d7238f19493_3 : Rule :=
  ⟨"慈城古县城的保护范围", "位于江北区慈城镇的原古城区（护城河以内）和慈湖及其周边地区"⟩
theorem rule_8d7238f19493_3 (e : Review) :
    assess check_8d7238f19493_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8d7238f19493_3.term = .yes ∧
      ((e.description check_8d7238f19493_3.meaning = .yes ∧ e.usage check_8d7238f19493_3.term = .no) ∨
       (e.description check_8d7238f19493_3.meaning = .no ∧ e.usage check_8d7238f19493_3.term = .yes)) :=
  conflict_iff check_8d7238f19493_3 e
example : tests check_8d7238f19493_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第三十八条（节选）　本条例所称传统建筑是指江北区人民政府根据《慈城历史文化保护区保护规划》确定公布的具有一定年代和保护价值，能够反映慈城古县城历史风貌和特色的，未公布为文物保护单位、文物保护点和历史建筑的建（构）筑物。
本法规术语与完整定义的双向比对
-/
def check_8d7238f19493_38 : Rule :=
  ⟨"传统建筑", "江北区人民政府根据《慈城历史文化保护区保护规划》确定公布的具有一定年代和保护价值，能够反映慈城古县城历史风貌和特色的，未公布为文物保护单位、文物保护点和历史建筑的建（构）筑物"⟩
theorem rule_8d7238f19493_38 (e : Review) :
    assess check_8d7238f19493_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8d7238f19493_38.term = .yes ∧
      ((e.description check_8d7238f19493_38.meaning = .yes ∧ e.usage check_8d7238f19493_38.term = .no) ∨
       (e.description check_8d7238f19493_38.meaning = .no ∧ e.usage check_8d7238f19493_38.term = .yes)) :=
  conflict_iff check_8d7238f19493_38 e
example : tests check_8d7238f19493_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三条（节选）　本条例所称数据，是指任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据。
本法规术语与完整定义的双向比对
-/
def check_17a0f069791d_3 : Rule :=
  ⟨"数据", "任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据"⟩
theorem rule_17a0f069791d_3 (e : Review) :
    assess check_17a0f069791d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_17a0f069791d_3.term = .yes ∧
      ((e.description check_17a0f069791d_3.meaning = .yes ∧ e.usage check_17a0f069791d_3.term = .no) ∨
       (e.description check_17a0f069791d_3.meaning = .no ∧ e.usage check_17a0f069791d_3.term = .yes)) :=
  conflict_iff check_17a0f069791d_3 e
example : tests check_17a0f069791d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第三十六条（节选）　本条例所称家庭成员,是指配偶、父母、子女和共同生活的兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。
本法规术语与完整定义的双向比对
-/
def check_12ca3594e2e8_36 : Rule :=
  ⟨"家庭成员", "配偶、父母、子女和共同生活的兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女"⟩
theorem rule_12ca3594e2e8_36 (e : Review) :
    assess check_12ca3594e2e8_36 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_12ca3594e2e8_36.term = .yes ∧
      ((e.description check_12ca3594e2e8_36.meaning = .yes ∧ e.usage check_12ca3594e2e8_36.term = .no) ∨
       (e.description check_12ca3594e2e8_36.meaning = .no ∧ e.usage check_12ca3594e2e8_36.term = .yes)) :=
  conflict_iff check_12ca3594e2e8_36 e
example : tests check_12ca3594e2e8_36 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
