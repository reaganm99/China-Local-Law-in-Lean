import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第九条（节选）　勤务辅警在公安机关指挥或者人民警察带领下依法协助开展下列工作：（一）接受、处理群众求助，依法化解矛盾纠纷；（二）开展社会治安防范、交通安全、禁毒等宣传教育；
按共同前提逐项核对前两项归属
-/
def check_ef64308d471f_9 : Rule :=
  ⟨"勤务辅警在公安机关指挥或者人民警察带领下依法协助开展下列工作", .member, "接受、处理群众求助，依法化解矛盾纠纷", "开展社会治安防范、交通安全、禁毒等宣传教育"⟩
theorem rule_ef64308d471f_9 (e : Evidence) (i : Position) :
    review check_ef64308d471f_9 e i = .listed ↔
    e.applies check_ef64308d471f_9 i (words check_ef64308d471f_9 i) = .yes ∧
    e.fact check_ef64308d471f_9 i (words check_ef64308d471f_9 i) = .yes :=
  positive_iff check_ef64308d471f_9 e i
example : tests check_ef64308d471f_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第三十二条（节选）　养老机构应当为老年人提供全日制集中住宿和照料护理等服务，主要包括下列内容:（一）符合食品安全要求和民族风俗习惯，适宜老年人的膳食；（二）符合老年人居住条件的住房，配备适合老年人安全保护要求的设施、设备以及用具；
按共同前提逐项核对前两项归属
-/
def check_11ce53b2c413_32 : Rule :=
  ⟨"养老机构应当为老年人提供全日制集中住宿和照料护理等服务，主要包括下列内容", .member, "符合食品安全要求和民族风俗习惯，适宜老年人的膳食", "符合老年人居住条件的住房，配备适合老年人安全保护要求的设施、设备以及用具"⟩
theorem rule_11ce53b2c413_32 (e : Evidence) (i : Position) :
    review check_11ce53b2c413_32 e i = .listed ↔
    e.applies check_11ce53b2c413_32 i (words check_11ce53b2c413_32 i) = .yes ∧
    e.fact check_11ce53b2c413_32 i (words check_11ce53b2c413_32 i) = .yes :=
  positive_iff check_11ce53b2c413_32 e i
example : tests check_11ce53b2c413_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第四十九条（节选）　各级人民政府应当开展农村低收入人口动态监测，实行分层分类帮扶：（一）对有劳动能力的农村低收入人口，帮助其发展产业、参与就业；（二）对低收入家庭中的重度残疾人、重病患者等完全或者部分丧失劳动能力的人口，按照规定将其纳入农村低保或者特困人员救助供养范围，并按照困难类型给予专项救助、临时救助；
按共同前提逐项核对前两项归属
-/
def check_2a24444358fe_49 : Rule :=
  ⟨"各级人民政府应当开展农村低收入人口动态监测，实行分层分类帮扶", .member, "对有劳动能力的农村低收入人口，帮助其发展产业、参与就业", "对低收入家庭中的重度残疾人、重病患者等完全或者部分丧失劳动能力的人口，按照规定将其纳入农村低保或者特困人员救助供养范围，并按照困难类型给予专项救助、临时救助"⟩
theorem rule_2a24444358fe_49 (e : Evidence) (i : Position) :
    review check_2a24444358fe_49 e i = .listed ↔
    e.applies check_2a24444358fe_49 i (words check_2a24444358fe_49 i) = .yes ∧
    e.fact check_2a24444358fe_49 i (words check_2a24444358fe_49 i) = .yes :=
  positive_iff check_2a24444358fe_49 e i
example : tests check_2a24444358fe_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十四条（节选）　各级劳动行政主管部门对矿山安全工作行使下列监督职责：（一）宣传矿山安全法律、法规，检查矿山企业和矿山企业主管部门贯彻执行矿山安全法律、法规的情况；（二）参加矿山建设工程安全设施的设计审查和竣工验收；
按共同前提逐项核对前两项归属
-/
def check_f641ea2e23fc_34 : Rule :=
  ⟨"各级劳动行政主管部门对矿山安全工作行使下列监督职责", .member, "宣传矿山安全法律、法规，检查矿山企业和矿山企业主管部门贯彻执行矿山安全法律、法规的情况", "参加矿山建设工程安全设施的设计审查和竣工验收"⟩
theorem rule_f641ea2e23fc_34 (e : Evidence) (i : Position) :
    review check_f641ea2e23fc_34 e i = .listed ↔
    e.applies check_f641ea2e23fc_34 i (words check_f641ea2e23fc_34 i) = .yes ∧
    e.fact check_f641ea2e23fc_34 i (words check_f641ea2e23fc_34 i) = .yes :=
  positive_iff check_f641ea2e23fc_34 e i
example : tests check_f641ea2e23fc_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十七条（节选）　县级以上人民政府应当按照下列标准划定国有水工程的管理和保护范围：（一）有堤防的河道（含湖泊）的管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防及护堤地；无堤防的河道（含湖泊），其管理范围为历史最高洪水位或者设计洪水位线以下的区域。（二）堤防管理范围为堤防本身、两侧护堤地、开挖河道及加固堤防所形成的充填区、堆土区等；在管理范围外一百米（沙基地段二百米）内划定堤防安全保护范围：1．长江干流大中型堤防的护堤地，临水侧不得窄于五十米，背水侧不得窄于三十米；2．长江干流其他堤防、淮河干流（含颍河茨河铺以下、涡河西阳集以下）及其重要支流堤防的护堤地，临水侧不得窄于三十米，背水侧不得窄于二十米；3．其他河道堤防的护堤地，临水侧和背水侧均不得窄于十米；4．与人工堤防形成圈堤的高地，其管理范围不小于相邻堤防。
按共同前提逐项核对前两项归属
-/
def check_8c4a1da34f05_17 : Rule :=
  ⟨"县级以上人民政府应当按照下列标准划定国有水工程的管理和保护范围", .member, "有堤防的河道（含湖泊）的管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防及护堤地；无堤防的河道（含湖泊），其管理范围为历史最高洪水位或者设计洪水位线以下的区域", "堤防管理范围为堤防本身、两侧护堤地、开挖河道及加固堤防所形成的充填区、堆土区等；在管理范围外一百米（沙基地段二百米）内划定堤防安全保护范围：1．长江干流大中型堤防的护堤地，临水侧不得窄于五十米，背水侧不得窄于三十米；2．长江干流其他堤防、淮河干流（含颍河茨河铺以下、涡河西阳集以下）及其重要支流堤防的护堤地，临水侧不得窄于三十米，背水侧不得窄于二十米；3．其他河道堤防的护堤地，临水侧和背水侧均不得窄于十米；4．与人工堤防形成圈堤的高地，其管理范围不小于相邻堤防"⟩
theorem rule_8c4a1da34f05_17 (e : Evidence) (i : Position) :
    review check_8c4a1da34f05_17 e i = .listed ↔
    e.applies check_8c4a1da34f05_17 i (words check_8c4a1da34f05_17 i) = .yes ∧
    e.fact check_8c4a1da34f05_17 i (words check_8c4a1da34f05_17 i) = .yes :=
  positive_iff check_8c4a1da34f05_17 e i
example : tests check_8c4a1da34f05_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第十一条（节选）　任何单位和个人不得在电力设施保护区内实施下列行为：（一）兴建可能危及电力设施安全的建筑物、构筑物；（二）堆放垃圾、矿渣、易燃物、易爆物等可能危及电力设施安全的物品；
按共同前提逐项核对前两项归属
-/
def check_d623e5a040e0_11 : Rule :=
  ⟨"任何单位和个人不得在电力设施保护区内实施下列行为", .member, "兴建可能危及电力设施安全的建筑物、构筑物", "堆放垃圾、矿渣、易燃物、易爆物等可能危及电力设施安全的物品"⟩
theorem rule_d623e5a040e0_11 (e : Evidence) (i : Position) :
    review check_d623e5a040e0_11 e i = .listed ↔
    e.applies check_d623e5a040e0_11 i (words check_d623e5a040e0_11 i) = .yes ∧
    e.fact check_d623e5a040e0_11 i (words check_d623e5a040e0_11 i) = .yes :=
  positive_iff check_d623e5a040e0_11 e i
example : tests check_d623e5a040e0_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三十七条（节选）　食品小作坊应当符合下列条件，取得食品小作坊登记证：（一）生产加工场所与有毒、有害场所和其他污染源保持安全距离；（二）生产加工区与生活区有效分隔；
按共同前提逐项核对前两项归属
-/
def check_fc44524b33ec_37 : Rule :=
  ⟨"食品小作坊应当符合下列条件，取得食品小作坊登记证", .member, "生产加工场所与有毒、有害场所和其他污染源保持安全距离", "生产加工区与生活区有效分隔"⟩
theorem rule_fc44524b33ec_37 (e : Evidence) (i : Position) :
    review check_fc44524b33ec_37 e i = .listed ↔
    e.applies check_fc44524b33ec_37 i (words check_fc44524b33ec_37 i) = .yes ∧
    e.fact check_fc44524b33ec_37 i (words check_fc44524b33ec_37 i) = .yes :=
  positive_iff check_fc44524b33ec_37 e i
example : tests check_fc44524b33ec_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
