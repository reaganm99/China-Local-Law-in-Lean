import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第四十四条（节选）　本条例中下列用语的含义是：（一）农业面源污染，是指在农业生产经营活动中，未按照规定使用农业投入品、处置农业废弃物所产生的污染物或者其他有害物质，超越环境质量标准，造成农业生态环境质量恶化的现象。（二）农业投入品，是指农药、兽药、化肥、饲料、饲料添加剂、农用薄膜和农业生产经营活动中使用的其他物质。
按引导语核对前两项的归属
-/
def check_ac4e1145cbad_44 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "农业面源污染，是指在农业生产经营活动中，未按照规定使用农业投入品、处置农业废弃物所产生的污染物或者其他有害物质，超越环境质量标准，造成农业生态环境质量恶化的现象", "农业投入品，是指农药、兽药、化肥、饲料、饲料添加剂、农用薄膜和农业生产经营活动中使用的其他物质"⟩
theorem rule_ac4e1145cbad_44 (e : Evidence) (i : Position) :
    review check_ac4e1145cbad_44 e i = .listed ↔
    e.applies check_ac4e1145cbad_44 i (words check_ac4e1145cbad_44 i) = .yes ∧
    e.fact check_ac4e1145cbad_44 i (words check_ac4e1145cbad_44 i) = .yes :=
  positive_iff check_ac4e1145cbad_44 e i
example : tests check_ac4e1145cbad_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第四十一条（节选）　城市管理主管部门相对集中行使下列行政处罚权，并可以实施相应的行政强制措施：（一）市容环境卫生管理方面法律、法规、规章规定的行政处罚权，强制拆除不符合城市容貌标准、环境卫生标准的建筑物和设施；（二）城市规划管理方面法律、法规、规章规定的行政处罚权；
按引导语核对前两项的归属
-/
def check_0369012b6af4_41 : Rule :=
  ⟨"城市管理主管部门相对集中行使下列行政处罚权，并可以实施相应的行政强制措施", .member, "市容环境卫生管理方面法律、法规、规章规定的行政处罚权，强制拆除不符合城市容貌标准、环境卫生标准的建筑物和设施", "城市规划管理方面法律、法规、规章规定的行政处罚权"⟩
theorem rule_0369012b6af4_41 (e : Evidence) (i : Position) :
    review check_0369012b6af4_41 e i = .listed ↔
    e.applies check_0369012b6af4_41 i (words check_0369012b6af4_41 i) = .yes ∧
    e.fact check_0369012b6af4_41 i (words check_0369012b6af4_41 i) = .yes :=
  positive_iff check_0369012b6af4_41 e i
example : tests check_0369012b6af4_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十一条（节选）　维护公共场所秩序，遵守下列行为规范：（一）在公共场所着装整洁得体，使用礼貌用语，不赤膊，不大声喧哗，不争吵谩骂。（二）购买商品、使用电梯、自助取餐等时，依次排队，不插队，不拥挤，不越线。
按引导语核对前两项的归属
-/
def check_9d27e3a0d5f8_11 : Rule :=
  ⟨"维护公共场所秩序，遵守下列行为规范", .member, "在公共场所着装整洁得体，使用礼貌用语，不赤膊，不大声喧哗，不争吵谩骂", "购买商品、使用电梯、自助取餐等时，依次排队，不插队，不拥挤，不越线"⟩
theorem rule_9d27e3a0d5f8_11 (e : Evidence) (i : Position) :
    review check_9d27e3a0d5f8_11 e i = .listed ↔
    e.applies check_9d27e3a0d5f8_11 i (words check_9d27e3a0d5f8_11 i) = .yes ∧
    e.fact check_9d27e3a0d5f8_11 i (words check_9d27e3a0d5f8_11 i) = .yes :=
  positive_iff check_9d27e3a0d5f8_11 e i
example : tests check_9d27e3a0d5f8_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十二条（节选）　维护公共卫生，遵守下列行为规范：（一）不随地吐痰，不随地大小便，不乱倒污水。（二）依法在指定的地点分类投放生活垃圾，不随意倾倒、抛撒或者堆放垃圾。
按引导语核对前两项的归属
-/
def check_9d27e3a0d5f8_12 : Rule :=
  ⟨"维护公共卫生，遵守下列行为规范", .member, "不随地吐痰，不随地大小便，不乱倒污水", "依法在指定的地点分类投放生活垃圾，不随意倾倒、抛撒或者堆放垃圾"⟩
theorem rule_9d27e3a0d5f8_12 (e : Evidence) (i : Position) :
    review check_9d27e3a0d5f8_12 e i = .listed ↔
    e.applies check_9d27e3a0d5f8_12 i (words check_9d27e3a0d5f8_12 i) = .yes ∧
    e.fact check_9d27e3a0d5f8_12 i (words check_9d27e3a0d5f8_12 i) = .yes :=
  positive_iff check_9d27e3a0d5f8_12 e i
example : tests check_9d27e3a0d5f8_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十四条（节选）　维护交通秩序，遵守下列行为规范：（一）按照交通信号的指示通行，服从交通警察的指挥。主动为执行紧急任务的军车、警车、消防车、救护车、工程救险车让行。驾驶人、乘车人不向车外抛洒物品。（二）驾驶车辆时，按照规定使用安全带或者佩戴安全头盔；行经人行横道时礼让行人；低速通过积水路段；不拨打、接听手持电话，不观看视频节目；不随意变道、穿插和超车；不违法使用灯光、喇叭；不违法载人、载物。
按引导语核对前两项的归属
-/
def check_9d27e3a0d5f8_14 : Rule :=
  ⟨"维护交通秩序，遵守下列行为规范", .member, "按照交通信号的指示通行，服从交通警察的指挥。主动为执行紧急任务的军车、警车、消防车、救护车、工程救险车让行。驾驶人、乘车人不向车外抛洒物品", "驾驶车辆时，按照规定使用安全带或者佩戴安全头盔；行经人行横道时礼让行人；低速通过积水路段；不拨打、接听手持电话，不观看视频节目；不随意变道、穿插和超车；不违法使用灯光、喇叭；不违法载人、载物"⟩
theorem rule_9d27e3a0d5f8_14 (e : Evidence) (i : Position) :
    review check_9d27e3a0d5f8_14 e i = .listed ↔
    e.applies check_9d27e3a0d5f8_14 i (words check_9d27e3a0d5f8_14 i) = .yes ∧
    e.fact check_9d27e3a0d5f8_14 i (words check_9d27e3a0d5f8_14 i) = .yes :=
  positive_iff check_9d27e3a0d5f8_14 e i
example : tests check_9d27e3a0d5f8_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十五条（节选）　维护邻里和谐，遵守下列行为规范：（一）邻里之间团结友爱、互帮互助。（二）不占用他人专有停车位，不堵塞他人车库，不以设置障碍物形式占用公共停车位。
按引导语核对前两项的归属
-/
def check_9d27e3a0d5f8_15 : Rule :=
  ⟨"维护邻里和谐，遵守下列行为规范", .member, "邻里之间团结友爱、互帮互助", "不占用他人专有停车位，不堵塞他人车库，不以设置障碍物形式占用公共停车位"⟩
theorem rule_9d27e3a0d5f8_15 (e : Evidence) (i : Position) :
    review check_9d27e3a0d5f8_15 e i = .listed ↔
    e.applies check_9d27e3a0d5f8_15 i (words check_9d27e3a0d5f8_15 i) = .yes ∧
    e.fact check_9d27e3a0d5f8_15 i (words check_9d27e3a0d5f8_15 i) = .yes :=
  positive_iff check_9d27e3a0d5f8_15 e i
example : tests check_9d27e3a0d5f8_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十七条（节选）　弘扬家庭美德，遵守下列行为规范：（一）尊敬长辈，赡养父母。（二）夫妻之间平等相待、相互扶持、互敬互爱。
按引导语核对前两项的归属
-/
def check_9d27e3a0d5f8_17 : Rule :=
  ⟨"弘扬家庭美德，遵守下列行为规范", .member, "尊敬长辈，赡养父母", "夫妻之间平等相待、相互扶持、互敬互爱"⟩
theorem rule_9d27e3a0d5f8_17 (e : Evidence) (i : Position) :
    review check_9d27e3a0d5f8_17 e i = .listed ↔
    e.applies check_9d27e3a0d5f8_17 i (words check_9d27e3a0d5f8_17 i) = .yes ∧
    e.fact check_9d27e3a0d5f8_17 i (words check_9d27e3a0d5f8_17 i) = .yes :=
  positive_iff check_9d27e3a0d5f8_17 e i
example : tests check_9d27e3a0d5f8_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第二十一条（节选）　维护旅游文明，遵守下列行为规范：（一）遵守旅游从业人员职业道德规范，态度友善，服务热情。（二）不破坏名胜古迹、文物、古树名木和其他历史文化遗产，不违规拍照、摄像。
按引导语核对前两项的归属
-/
def check_9d27e3a0d5f8_21 : Rule :=
  ⟨"维护旅游文明，遵守下列行为规范", .member, "遵守旅游从业人员职业道德规范，态度友善，服务热情", "不破坏名胜古迹、文物、古树名木和其他历史文化遗产，不违规拍照、摄像"⟩
theorem rule_9d27e3a0d5f8_21 (e : Evidence) (i : Position) :
    review check_9d27e3a0d5f8_21 e i = .listed ↔
    e.applies check_9d27e3a0d5f8_21 i (words check_9d27e3a0d5f8_21 i) = .yes ∧
    e.fact check_9d27e3a0d5f8_21 i (words check_9d27e3a0d5f8_21 i) = .yes :=
  positive_iff check_9d27e3a0d5f8_21 e i
example : tests check_9d27e3a0d5f8_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第二十二条（节选）　维护经营文明，遵守下列行为规范：（一）不欺骗、误导或者强制消费者交易，不缺斤少两，不以次充好。（二）不设计、制作、发布含有违背社会主义核心价值观、中华民族优秀传统文化、社会主义精神文明建设要求的广告。
按引导语核对前两项的归属
-/
def check_9d27e3a0d5f8_22 : Rule :=
  ⟨"维护经营文明，遵守下列行为规范", .member, "不欺骗、误导或者强制消费者交易，不缺斤少两，不以次充好", "不设计、制作、发布含有违背社会主义核心价值观、中华民族优秀传统文化、社会主义精神文明建设要求的广告"⟩
theorem rule_9d27e3a0d5f8_22 (e : Evidence) (i : Position) :
    review check_9d27e3a0d5f8_22 e i = .listed ↔
    e.applies check_9d27e3a0d5f8_22 i (words check_9d27e3a0d5f8_22 i) = .yes ∧
    e.fact check_9d27e3a0d5f8_22 i (words check_9d27e3a0d5f8_22 i) = .yes :=
  positive_iff check_9d27e3a0d5f8_22 e i
example : tests check_9d27e3a0d5f8_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
