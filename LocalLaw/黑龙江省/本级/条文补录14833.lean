import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第二条（节选）　本条例所称的公开管理，是指企业、事业单位将重要决策、生产经营管理的重大事项、涉及职工切身利益的事项和领导班子建设及廉政建设的事项等向职工公开，并接受职工监督的活动。
本法规术语与完整定义的双向比对
-/
def check_ee18577bbcff_2 : Rule :=
  ⟨"公开管理", "企业、事业单位将重要决策、生产经营管理的重大事项、涉及职工切身利益的事项和领导班子建设及廉政建设的事项等向职工公开，并接受职工监督的活动"⟩
theorem rule_ee18577bbcff_2 (e : Review) :
    assess check_ee18577bbcff_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ee18577bbcff_2.term = .yes ∧
      ((e.description check_ee18577bbcff_2.meaning = .yes ∧ e.usage check_ee18577bbcff_2.term = .no) ∨
       (e.description check_ee18577bbcff_2.meaning = .no ∧ e.usage check_ee18577bbcff_2.term = .yes)) :=
  conflict_iff check_ee18577bbcff_2 e
example : tests check_ee18577bbcff_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二条（节选）　本条例所称体育场所，是指用于体育竞赛、训练、教学和开展群众性体育活动的场地、建筑物和固定设施，包括向社会开放的公共体育场所和单位使用的非公共体育场所。
本法规术语与完整定义的双向比对
-/
def check_c19d20ccd193_2 : Rule :=
  ⟨"体育场所", "用于体育竞赛、训练、教学和开展群众性体育活动的场地、建筑物和固定设施，包括向社会开放的公共体育场所和单位使用的非公共体育场所"⟩
theorem rule_c19d20ccd193_2 (e : Review) :
    assess check_c19d20ccd193_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c19d20ccd193_2.term = .yes ∧
      ((e.description check_c19d20ccd193_2.meaning = .yes ∧ e.usage check_c19d20ccd193_2.term = .no) ∨
       (e.description check_c19d20ccd193_2.meaning = .no ∧ e.usage check_c19d20ccd193_2.term = .yes)) :=
  conflict_iff check_c19d20ccd193_2 e
example : tests check_c19d20ccd193_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二条（节选）　本条例所称失业人员，是指在法定劳动年龄内，具有劳动能力，与用人单位依法解除劳动关系而失去工作，并已参加失业保险的人员。
本法规术语与完整定义的双向比对
-/
def check_fe251720b6fc_2 : Rule :=
  ⟨"失业人员", "在法定劳动年龄内，具有劳动能力，与用人单位依法解除劳动关系而失去工作，并已参加失业保险的人员"⟩
theorem rule_fe251720b6fc_2 (e : Review) :
    assess check_fe251720b6fc_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fe251720b6fc_2.term = .yes ∧
      ((e.description check_fe251720b6fc_2.meaning = .yes ∧ e.usage check_fe251720b6fc_2.term = .no) ∨
       (e.description check_fe251720b6fc_2.meaning = .no ∧ e.usage check_fe251720b6fc_2.term = .yes)) :=
  conflict_iff check_fe251720b6fc_2 e
example : tests check_fe251720b6fc_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第五十三条（节选）　本条例所称生牛奶，是指未经加工的牛奶。
本法规术语与完整定义的双向比对
-/
def check_0256bb63654b_53 : Rule :=
  ⟨"生牛奶", "未经加工的牛奶"⟩
theorem rule_0256bb63654b_53 (e : Review) :
    assess check_0256bb63654b_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0256bb63654b_53.term = .yes ∧
      ((e.description check_0256bb63654b_53.meaning = .yes ∧ e.usage check_0256bb63654b_53.term = .no) ∨
       (e.description check_0256bb63654b_53.meaning = .no ∧ e.usage check_0256bb63654b_53.term = .yes)) :=
  conflict_iff check_0256bb63654b_53 e
example : tests check_0256bb63654b_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二条（节选）　本条例所称汉语言文字是指国家通用的语言文字，即普通话和规范汉字。
本法规术语与完整定义的双向比对
-/
def check_eb04d6a5d824_2 : Rule :=
  ⟨"汉语言文字", "国家通用的语言文字，即普通话和规范汉字"⟩
theorem rule_eb04d6a5d824_2 (e : Review) :
    assess check_eb04d6a5d824_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb04d6a5d824_2.term = .yes ∧
      ((e.description check_eb04d6a5d824_2.meaning = .yes ∧ e.usage check_eb04d6a5d824_2.term = .no) ∨
       (e.description check_eb04d6a5d824_2.meaning = .no ∧ e.usage check_eb04d6a5d824_2.term = .yes)) :=
  conflict_iff check_eb04d6a5d824_2 e
example : tests check_eb04d6a5d824_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三条（节选）　本条例所称绿色食品，是指产自优良生态环境、按照绿色食品标准生产、实行全程质量控制并获得绿色食品标志使用权的安全、优质食用农产品及相关产品。
本法规术语与完整定义的双向比对
-/
def check_b37d833d52df_3 : Rule :=
  ⟨"绿色食品", "产自优良生态环境、按照绿色食品标准生产、实行全程质量控制并获得绿色食品标志使用权的安全、优质食用农产品及相关产品"⟩
theorem rule_b37d833d52df_3 (e : Review) :
    assess check_b37d833d52df_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b37d833d52df_3.term = .yes ∧
      ((e.description check_b37d833d52df_3.meaning = .yes ∧ e.usage check_b37d833d52df_3.term = .no) ∨
       (e.description check_b37d833d52df_3.meaning = .no ∧ e.usage check_b37d833d52df_3.term = .yes)) :=
  conflict_iff check_b37d833d52df_3 e
example : tests check_b37d833d52df_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十七条（节选）　本条例所称近亲属，是指捐献人的配偶、成年子女、父母。
本法规术语与完整定义的双向比对
-/
def check_2890d68474e8_37 : Rule :=
  ⟨"近亲属", "捐献人的配偶、成年子女、父母"⟩
theorem rule_2890d68474e8_37 (e : Review) :
    assess check_2890d68474e8_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2890d68474e8_37.term = .yes ∧
      ((e.description check_2890d68474e8_37.meaning = .yes ∧ e.usage check_2890d68474e8_37.term = .no) ∨
       (e.description check_2890d68474e8_37.meaning = .no ∧ e.usage check_2890d68474e8_37.term = .yes)) :=
  conflict_iff check_2890d68474e8_37 e
example : tests check_2890d68474e8_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
