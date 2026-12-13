import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第六条（节选）　农田机井管护应当达到以下标准：（一）井口平整，井壁无裂缝、无坍塌；（二）水质达到灌溉标准，涌水量达到灌溉取水标准；
按引导语核对前两项义务
-/
def check_436f31576348_6 : Rule :=
  ⟨"农田机井管护应当达到以下标准", .must, "井口平整，井壁无裂缝、无坍塌", "水质达到灌溉标准，涌水量达到灌溉取水标准"⟩
theorem rule_436f31576348_6 (e : Evidence) (i : Position) :
    review check_436f31576348_6 e i = .fulfilled ↔
    e.applies check_436f31576348_6 i (words check_436f31576348_6 i) = .yes ∧
    e.fact check_436f31576348_6 i (words check_436f31576348_6 i) = .yes :=
  positive_iff check_436f31576348_6 e i
example : tests check_436f31576348_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第九条（节选）　施工单位施工应当制定扬尘污染防治实施方案，并遵守下列规定：（一）施工工地设置硬质围挡或者围墙，并采取洒水等抑尘措施；（二）施工工地内堆放的易产生扬尘污染的物料，以及建筑土方、建筑垃圾、工程渣土等采取覆盖、密闭或者其他抑尘措施；覆盖材料符合绿色环保要求；对已风化、破损达不到防尘效果的防尘网及时更换；
按引导语核对前两项义务
-/
def check_331a29eef70e_9 : Rule :=
  ⟨"施工单位施工应当制定扬尘污染防治实施方案，并遵守下列规定", .must, "施工工地设置硬质围挡或者围墙，并采取洒水等抑尘措施", "施工工地内堆放的易产生扬尘污染的物料，以及建筑土方、建筑垃圾、工程渣土等采取覆盖、密闭或者其他抑尘措施；覆盖材料符合绿色环保要求；对已风化、破损达不到防尘效果的防尘网及时更换"⟩
theorem rule_331a29eef70e_9 (e : Evidence) (i : Position) :
    review check_331a29eef70e_9 e i = .fulfilled ↔
    e.applies check_331a29eef70e_9 i (words check_331a29eef70e_9 i) = .yes ∧
    e.fact check_331a29eef70e_9 i (words check_331a29eef70e_9 i) = .yes :=
  positive_iff check_331a29eef70e_9 e i
example : tests check_331a29eef70e_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第九条（节选）　公安派出所应当履行下列职责：（一）配合有关部门开展消防宣传教育，指导、督促村（居）民委员会、居民住宅区的物业服务企业等落实消防安全措施，并开展日常消防监督检查；（二）依据职责处理居民住宅区消防安全中违反治安管理的行为；
按引导语核对前两项义务
-/
def check_a8c97fc4fc55_9 : Rule :=
  ⟨"公安派出所应当履行下列职责", .must, "配合有关部门开展消防宣传教育，指导、督促村（居）民委员会、居民住宅区的物业服务企业等落实消防安全措施，并开展日常消防监督检查", "依据职责处理居民住宅区消防安全中违反治安管理的行为"⟩
theorem rule_a8c97fc4fc55_9 (e : Evidence) (i : Position) :
    review check_a8c97fc4fc55_9 e i = .fulfilled ↔
    e.applies check_a8c97fc4fc55_9 i (words check_a8c97fc4fc55_9 i) = .yes ∧
    e.fact check_a8c97fc4fc55_9 i (words check_a8c97fc4fc55_9 i) = .yes :=
  positive_iff check_a8c97fc4fc55_9 e i
example : tests check_a8c97fc4fc55_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第二十九条（节选）　市、县（市）、区人民政府及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）无故拖延消防设计审查、消防验收，或者对不符合消防安全要求的准予审查合格、消防验收合格的；（二）发现火灾隐患不及时通知有关单位或者个人整改的；
按引导语核对前两项的归属
-/
def check_a8c97fc4fc55_29 : Rule :=
  ⟨"市、县（市）、区人民政府及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "无故拖延消防设计审查、消防验收，或者对不符合消防安全要求的准予审查合格、消防验收合格的", "发现火灾隐患不及时通知有关单位或者个人整改的"⟩
theorem rule_a8c97fc4fc55_29 (e : Evidence) (i : Position) :
    review check_a8c97fc4fc55_29 e i = .listed ↔
    e.applies check_a8c97fc4fc55_29 i (words check_a8c97fc4fc55_29 i) = .yes ∧
    e.fact check_a8c97fc4fc55_29 i (words check_a8c97fc4fc55_29 i) = .yes :=
  positive_iff check_a8c97fc4fc55_29 e i
example : tests check_a8c97fc4fc55_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第十二条（节选）　禁止在市区饮用水水源二级保护区内从事以下行为：（一）设置排污口；（二）新建、改建、扩建排放污染物的建设项目；
按引导语核对前两项的归属
-/
def check_da10778a139f_12 : Rule :=
  ⟨"禁止在市区饮用水水源二级保护区内从事以下行为", .member, "设置排污口", "新建、改建、扩建排放污染物的建设项目"⟩
theorem rule_da10778a139f_12 (e : Evidence) (i : Position) :
    review check_da10778a139f_12 e i = .listed ↔
    e.applies check_da10778a139f_12 i (words check_da10778a139f_12 i) = .yes ∧
    e.fact check_da10778a139f_12 i (words check_da10778a139f_12 i) = .yes :=
  positive_iff check_da10778a139f_12 e i
example : tests check_da10778a139f_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第二十七条（节选）　违反本条例第十四条规定的，按照下列规定予以处罚：（一）违反第一项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；（二）违反第二项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上一百万元以下的罚款；逾期不采取治理措施的，市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门可以依法指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
按引导语核对前两项的归属
-/
def check_da10778a139f_27 : Rule :=
  ⟨"违反本条例第十四条规定的，按照下列规定予以处罚", .member, "违反第一项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭", "违反第二项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上一百万元以下的罚款；逾期不采取治理措施的，市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门可以依法指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭"⟩
theorem rule_da10778a139f_27 (e : Evidence) (i : Position) :
    review check_da10778a139f_27 e i = .listed ↔
    e.applies check_da10778a139f_27 i (words check_da10778a139f_27 i) = .yes ∧
    e.fact check_da10778a139f_27 i (words check_da10778a139f_27 i) = .yes :=
  positive_iff check_da10778a139f_27 e i
example : tests check_da10778a139f_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第二十七条（节选）　倡导和鼓励以下行为：（一）参与志愿服务活动；（二）开展关爱空巢老人、留守儿童、残疾人和其他社会公益活动；
按引导语核对前两项的归属
-/
def check_441ce5c388cc_27 : Rule :=
  ⟨"倡导和鼓励以下行为", .member, "参与志愿服务活动", "开展关爱空巢老人、留守儿童、残疾人和其他社会公益活动"⟩
theorem rule_441ce5c388cc_27 (e : Evidence) (i : Position) :
    review check_441ce5c388cc_27 e i = .listed ↔
    e.applies check_441ce5c388cc_27 i (words check_441ce5c388cc_27 i) = .yes ∧
    e.fact check_441ce5c388cc_27 i (words check_441ce5c388cc_27 i) = .yes :=
  positive_iff check_441ce5c388cc_27 e i
example : tests check_441ce5c388cc_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
