import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第十六条（节选）　市人民政府、市中级人民法院和市人民检察院向市人民代表大会常务委员会报告工作，由其负责人到会报告，市人民政府也可以委托其所属工作部门主要负责人到会报告。
可选委托记录
-/
def check_d204bd00ac2f_16 : Rule :=
  ⟨"市人民政府、市中级人民法院和市人民检察院向市人民代表大会常务委员会报告工作，由其负责人到会报告，市人民政府也", "委托其所属工作部门主要负责人到会报告", .delegate⟩
theorem rule_d204bd00ac2f_16 (e : Evidence) :
    (review check_d204bd00ac2f_16 e = success check_d204bd00ac2f_16.mode ↔
      e.scope check_d204bd00ac2f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d204bd00ac2f_16 e = .yes ∧ e.actionRecord check_d204bd00ac2f_16.action = .yes) ∧
    (review check_d204bd00ac2f_16 e = .unused ↔
      e.scope check_d204bd00ac2f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d204bd00ac2f_16 e, unused_iff check_d204bd00ac2f_16 e⟩
example : tests check_d204bd00ac2f_16 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十六条（节选）　执法检查可以采用现场查看、听取汇报、召开座谈会、个别走访、抽样调查、调阅档案资料及其他必要的方式，详细了解掌握法律、法规实施的真实情况。
可选行为记录
-/
def check_d204bd00ac2f_36 : Rule :=
  ⟨"执法检查", "采用现场查看、听取汇报、召开座谈会、个别走访、抽样调查、调阅档案资料及其他必要的方式，详细了解掌握法律、法规实施的真实情况", .ordinary⟩
theorem rule_d204bd00ac2f_36 (e : Evidence) :
    (review check_d204bd00ac2f_36 e = success check_d204bd00ac2f_36.mode ↔
      e.scope check_d204bd00ac2f_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d204bd00ac2f_36 e = .yes ∧ e.actionRecord check_d204bd00ac2f_36.action = .yes) ∧
    (review check_d204bd00ac2f_36 e = .unused ↔
      e.scope check_d204bd00ac2f_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d204bd00ac2f_36 e, unused_iff check_d204bd00ac2f_36 e⟩
example : tests check_d204bd00ac2f_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十四条（节选）　分组专题视察可以同专业代表组活动相结合。
可选行为记录
-/
def check_d204bd00ac2f_54 : Rule :=
  ⟨"分组专题视察", "同专业代表组活动相结合", .ordinary⟩
theorem rule_d204bd00ac2f_54 (e : Evidence) :
    (review check_d204bd00ac2f_54 e = success check_d204bd00ac2f_54.mode ↔
      e.scope check_d204bd00ac2f_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d204bd00ac2f_54 e = .yes ∧ e.actionRecord check_d204bd00ac2f_54.action = .yes) ∧
    (review check_d204bd00ac2f_54 e = .unused ↔
      e.scope check_d204bd00ac2f_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d204bd00ac2f_54 e, unused_iff check_d204bd00ac2f_54 e⟩
example : tests check_d204bd00ac2f_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第六条（节选）　临时召集的会议，可以临时通知。
可选行为记录
-/
def check_37b178b023ed_6 : Rule :=
  ⟨"临时召集的会议，", "临时通知", .ordinary⟩
theorem rule_37b178b023ed_6 (e : Evidence) :
    (review check_37b178b023ed_6 e = success check_37b178b023ed_6.mode ↔
      e.scope check_37b178b023ed_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_37b178b023ed_6 e = .yes ∧ e.actionRecord check_37b178b023ed_6.action = .yes) ∧
    (review check_37b178b023ed_6 e = .unused ↔
      e.scope check_37b178b023ed_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_37b178b023ed_6 e, unused_iff check_37b178b023ed_6 e⟩
example : tests check_37b178b023ed_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第十五条（节选）　国有、集体企业及国家和集体控股企业以外的企业，可以参照本条例，采取与本单位相适应的形式实行企务公开，组织职工参与企业民主管理，保障职工的合法权益。
可选行为记录
-/
def check_feb4429d0b5c_15 : Rule :=
  ⟨"国有、集体企业及国家和集体控股企业以外的企业，", "参照本条例，采取与本单位相适应的形式实行企务公开，组织职工参与企业民主管理，保障职工的合法权益", .ordinary⟩
theorem rule_feb4429d0b5c_15 (e : Evidence) :
    (review check_feb4429d0b5c_15 e = success check_feb4429d0b5c_15.mode ↔
      e.scope check_feb4429d0b5c_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_feb4429d0b5c_15 e = .yes ∧ e.actionRecord check_feb4429d0b5c_15.action = .yes) ∧
    (review check_feb4429d0b5c_15 e = .unused ↔
      e.scope check_feb4429d0b5c_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_feb4429d0b5c_15 e, unused_iff check_feb4429d0b5c_15 e⟩
example : tests check_feb4429d0b5c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第三条（节选）　人数较多或者居住分散的村，可以推选产生村民代表组成村民代表会议，讨论决定村民会议依法授权的事项。
可选行为记录
-/
def check_4fa1d4f2493f_3 : Rule :=
  ⟨"人数较多或者居住分散的村，", "推选产生村民代表组成村民代表会议，讨论决定村民会议依法授权的事项", .ordinary⟩
theorem rule_4fa1d4f2493f_3 (e : Evidence) :
    (review check_4fa1d4f2493f_3 e = success check_4fa1d4f2493f_3.mode ↔
      e.scope check_4fa1d4f2493f_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4fa1d4f2493f_3 e = .yes ∧ e.actionRecord check_4fa1d4f2493f_3.action = .yes) ∧
    (review check_4fa1d4f2493f_3 e = .unused ↔
      e.scope check_4fa1d4f2493f_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4fa1d4f2493f_3 e, unused_iff check_4fa1d4f2493f_3 e⟩
example : tests check_4fa1d4f2493f_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第八条（节选）　村民或者村民代表在村民会议或者村民代表会议上可以根据议题发表自己的意见，并且对各项议题进行表决。
可选行为记录
-/
def check_4fa1d4f2493f_8 : Rule :=
  ⟨"村民或者村民代表在村民会议或者村民代表会议上", "根据议题发表自己的意见，并且对各项议题进行表决", .ordinary⟩
theorem rule_4fa1d4f2493f_8 (e : Evidence) :
    (review check_4fa1d4f2493f_8 e = success check_4fa1d4f2493f_8.mode ↔
      e.scope check_4fa1d4f2493f_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4fa1d4f2493f_8 e = .yes ∧ e.actionRecord check_4fa1d4f2493f_8.action = .yes) ∧
    (review check_4fa1d4f2493f_8 e = .unused ↔
      e.scope check_4fa1d4f2493f_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4fa1d4f2493f_8 e, unused_iff check_4fa1d4f2493f_8 e⟩
example : tests check_4fa1d4f2493f_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
