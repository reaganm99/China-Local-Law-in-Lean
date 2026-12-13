import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第七条（节选）　市人民代表大会常务委员会在人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）审议通过市人民代表大会常务委员会代表资格审查委员会关于选举的或者补选的市人民代表大会代表资格审查报告；（三）提出主席团、秘书长和副秘书长名单草案；（四）决定列席会议人员名单草案；（五）审议市人大常委会工作报告；（六）组织代表开展视察和调研活动；（七）其他准备事项。
按项核对列明工作
-/
def check_e0cec71978f7_7 : Rule :=
  ⟨"市人民代表大会常务委员会在人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "审议通过市人民代表大会常务委员会代表资格审查委员会关于选举的或者补选的市人民代表大会代表资格审查报告", "提出主席团、秘书长和副秘书长名单草案", "决定列席会议人员名单草案", "审议市人大常委会工作报告", "组织代表开展视察和调研活动", "其他准备事项"]⟩
theorem rule_e0cec71978f7_7 (i : Nat) (e : Evidence) :
    review check_e0cec71978f7_7 i e = positive check_e0cec71978f7_7.mode ↔
    e.scope check_e0cec71978f7_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0cec71978f7_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0cec71978f7_7 i e
example : tests check_e0cec71978f7_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第十三条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人轮流担任每次大会全体会议的执行主席，并决定下列事项：（一）大会副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_e0cec71978f7_13 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人轮流担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["大会副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_e0cec71978f7_13 (i : Nat) (e : Evidence) :
    review check_e0cec71978f7_13 i e = positive check_e0cec71978f7_13.mode ↔
    e.scope check_e0cec71978f7_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0cec71978f7_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0cec71978f7_13 i e
example : tests check_e0cec71978f7_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第十条（节选）　倡导下列文明行为:（一）在公共场所着装整洁、言行举止得体；（二）等候服务遵守秩序、依次排队；（三）文明如厕、保持公厕卫生、爱护公厕设施；（四）使用电梯先出后进，上下楼梯靠右侧行走;（五）乘坐公共交通工具，主动为老、弱、病、残、孕及怀抱婴幼儿乘客让座，并提供必要的帮助;（六）践行绿色低碳生活方式，节约水电油气等资源；（七）合理消费、文明用餐、厉行节约；（八）移风易俗,文明节俭办理婚丧嫁娶等事宜;（九）旅游时，尊重当地风俗习惯，文化传统，尊重英雄人物和历史文化名人；（十）爱护园林、绿地和水体；（十一）法律、法规倡导的其他文明行为。
按项核对政策支持
-/
def check_830dcdfbbb1d_10 : Rule :=
  ⟨"倡导下列文明行为:", .support, ["在公共场所着装整洁、言行举止得体", "等候服务遵守秩序、依次排队", "文明如厕、保持公厕卫生、爱护公厕设施", "使用电梯先出后进，上下楼梯靠右侧行走", "乘坐公共交通工具，主动为老、弱、病、残、孕及怀抱婴幼儿乘客让座，并提供必要的帮助", "践行绿色低碳生活方式，节约水电油气等资源", "合理消费、文明用餐、厉行节约", "移风易俗,文明节俭办理婚丧嫁娶等事宜", "旅游时，尊重当地风俗习惯，文化传统，尊重英雄人物和历史文化名人", "爱护园林、绿地和水体", "法律、法规倡导的其他文明行为"]⟩
theorem rule_830dcdfbbb1d_10 (i : Nat) (e : Evidence) :
    review check_830dcdfbbb1d_10 i e = positive check_830dcdfbbb1d_10.mode ↔
    e.scope check_830dcdfbbb1d_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_830dcdfbbb1d_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_830dcdfbbb1d_10 i e
example : tests check_830dcdfbbb1d_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第二十八条（节选）　市、区（县）人民政府及有关部门应当科学规划、合理布局,加强城乡规划建设管理,推动城乡人居环境整治，保护城乡历史文化和特色风貌,创造美丽整洁的生活环境，建设并完善下列公共服务设施：（一）道路、桥梁、公共交通工具、交通标志标线等交通设施;（二）人行横道、绿化照明、停车泊位等市政设施;（三）盲道、坡道、电梯等无障碍设施;（四）商场、超市、农贸市场、集市市场等生活设施;（五）图书馆、博物馆、科技馆、影剧院、体育场（馆）等公共文化设施;（六）公园、广场等休闲娱乐、体育健身设施;（七）居住小区、街道、楼宇、门牌等标志设施;（八）公共厕所、垃圾存放清运、污水收集处理等环卫设施;（九）广告栏、宣传栏等广告宣传设施;（十）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_830dcdfbbb1d_28 : Rule :=
  ⟨"市、区（县）人民政府及有关部门应当科学规划、合理布局,加强城乡规划建设管理,推动城乡人居环境整治，保护城乡历史文化和特色风貌,创造美丽整洁的生活环境，建设并完善下列公共服务设施：", .duty, ["道路、桥梁、公共交通工具、交通标志标线等交通设施", "人行横道、绿化照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍设施", "商场、超市、农贸市场、集市市场等生活设施", "图书馆、博物馆、科技馆、影剧院、体育场（馆）等公共文化设施", "公园、广场等休闲娱乐、体育健身设施", "居住小区、街道、楼宇、门牌等标志设施", "公共厕所、垃圾存放清运、污水收集处理等环卫设施", "广告栏、宣传栏等广告宣传设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_830dcdfbbb1d_28 (i : Nat) (e : Evidence) :
    review check_830dcdfbbb1d_28 i e = positive check_830dcdfbbb1d_28.mode ↔
    e.scope check_830dcdfbbb1d_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_830dcdfbbb1d_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_830dcdfbbb1d_28 i e
example : tests check_830dcdfbbb1d_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
