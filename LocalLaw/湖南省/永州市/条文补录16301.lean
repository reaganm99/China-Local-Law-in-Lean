import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第六条（节选）　公园和广场内应当整洁、美观、有序，符合下列要求：（一）绿化植被长势良好、造型美观、品种优化；（二）建（构）筑物及各类设备、设施、标牌保持完好，符合规范；
按引导语核对前两项义务
-/
def check_d0707bcd21d7_6 : Rule :=
  ⟨"公园和广场内应当整洁、美观、有序，符合下列要求", .must, "绿化植被长势良好、造型美观、品种优化", "建（构）筑物及各类设备、设施、标牌保持完好，符合规范"⟩
theorem rule_d0707bcd21d7_6 (e : Evidence) (i : Position) :
    review check_d0707bcd21d7_6 e i = .fulfilled ↔
    e.applies check_d0707bcd21d7_6 i (words check_d0707bcd21d7_6 i) = .yes ∧
    e.fact check_d0707bcd21d7_6 i (words check_d0707bcd21d7_6 i) = .yes :=
  positive_iff check_d0707bcd21d7_6 e i
example : tests check_d0707bcd21d7_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第十二条（节选）　保护本市行政区域内具有较大影响的民俗、传统戏剧、优秀传统文化等非物质文化遗产的真实性、整体性和传承性，以及与非物质文化遗产表现形式相关的实物、场所:（一）女书习俗，舜帝祭典，瑶家坐歌堂，洗泥节、奏铛、抬阁等民俗；（二）祁剧、祁阳小调、道县调子戏、零陵渔鼓、花鼓戏等传统戏剧和曲艺；
按引导语核对前两项的归属
-/
def check_a45f5beba1f6_12 : Rule :=
  ⟨"保护本市行政区域内具有较大影响的民俗、传统戏剧、优秀传统文化等非物质文化遗产的真实性、整体性和传承性，以及与非物质文化遗产表现形式相关的实物、场所", .member, "女书习俗，舜帝祭典，瑶家坐歌堂，洗泥节、奏铛、抬阁等民俗", "祁剧、祁阳小调、道县调子戏、零陵渔鼓、花鼓戏等传统戏剧和曲艺"⟩
theorem rule_a45f5beba1f6_12 (e : Evidence) (i : Position) :
    review check_a45f5beba1f6_12 e i = .listed ↔
    e.applies check_a45f5beba1f6_12 i (words check_a45f5beba1f6_12 i) = .yes ∧
    e.fact check_a45f5beba1f6_12 i (words check_a45f5beba1f6_12 i) = .yes :=
  positive_iff check_a45f5beba1f6_12 e i
example : tests check_a45f5beba1f6_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第十三条（节选）　农贸市场开办者应当履行下列权责：（一）与场内经营者签订摊位租赁协议，就经营、管理、安全等事项作出约定，明确双方权利义务；（二）按照食品安全管理、摊位划定的要求设置交易区，按照食品、食用农产品类别实行分区销售，划定不少于农贸市场总面积百分之十的区域作为自产农产品销售区，加强对该区域摊位使用的日常管理，对在该区域的自产农产品销售者进行身份信息登记，免收市场摊位租赁服务费；
按引导语核对前两项义务
-/
def check_24c5a6cae68f_13 : Rule :=
  ⟨"农贸市场开办者应当履行下列权责", .must, "与场内经营者签订摊位租赁协议，就经营、管理、安全等事项作出约定，明确双方权利义务", "按照食品安全管理、摊位划定的要求设置交易区，按照食品、食用农产品类别实行分区销售，划定不少于农贸市场总面积百分之十的区域作为自产农产品销售区，加强对该区域摊位使用的日常管理，对在该区域的自产农产品销售者进行身份信息登记，免收市场摊位租赁服务费"⟩
theorem rule_24c5a6cae68f_13 (e : Evidence) (i : Position) :
    review check_24c5a6cae68f_13 e i = .fulfilled ↔
    e.applies check_24c5a6cae68f_13 i (words check_24c5a6cae68f_13 i) = .yes ∧
    e.fact check_24c5a6cae68f_13 i (words check_24c5a6cae68f_13 i) = .yes :=
  positive_iff check_24c5a6cae68f_13 e i
example : tests check_24c5a6cae68f_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第八条（节选）　鼓励下列文明行为：（一）见义勇为；（二）现场救护；
按引导语核对前两项的归属
-/
def check_3ac8cd2d41a5_8 : Rule :=
  ⟨"鼓励下列文明行为", .member, "见义勇为", "现场救护"⟩
theorem rule_3ac8cd2d41a5_8 (e : Evidence) (i : Position) :
    review check_3ac8cd2d41a5_8 e i = .listed ↔
    e.applies check_3ac8cd2d41a5_8 i (words check_3ac8cd2d41a5_8 i) = .yes ∧
    e.fact check_3ac8cd2d41a5_8 i (words check_3ac8cd2d41a5_8 i) = .yes :=
  positive_iff check_3ac8cd2d41a5_8 e i
example : tests check_3ac8cd2d41a5_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第二十条（节选）　倡导下列乡风文明行为：（一）遵守村规民约，维护乡村良俗，乡邻和谐互助，关爱留守老人、妇女、儿童、残疾人等社会群体；（二）保护乡村风貌，爱护环境卫生，保持房前屋后干净、整洁，圈养家畜家禽，及时清理畜禽粪便，及时清理和妥善处理生活污水、生活垃圾，使用卫生厕所；
按引导语核对前两项的归属
-/
def check_3ac8cd2d41a5_20 : Rule :=
  ⟨"倡导下列乡风文明行为", .member, "遵守村规民约，维护乡村良俗，乡邻和谐互助，关爱留守老人、妇女、儿童、残疾人等社会群体", "保护乡村风貌，爱护环境卫生，保持房前屋后干净、整洁，圈养家畜家禽，及时清理畜禽粪便，及时清理和妥善处理生活污水、生活垃圾，使用卫生厕所"⟩
theorem rule_3ac8cd2d41a5_20 (e : Evidence) (i : Position) :
    review check_3ac8cd2d41a5_20 e i = .listed ↔
    e.applies check_3ac8cd2d41a5_20 i (words check_3ac8cd2d41a5_20 i) = .yes ∧
    e.fact check_3ac8cd2d41a5_20 i (words check_3ac8cd2d41a5_20 i) = .yes :=
  positive_iff check_3ac8cd2d41a5_20 e i
example : tests check_3ac8cd2d41a5_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第二十二条（节选）　在公共环境卫生方面，重点治理下列不文明行为：（一）乱丢烟头、果皮、纸屑、塑料袋、口罩等废弃物，乱吐口香糖、槟榔渣、甘蔗渣等食物残渣，随地吐痰、便溺；（二）不按规定分类投放生活垃圾，随意倾倒、抛撒、堆放生活垃圾或者建筑垃圾，随意焚烧生活垃圾；
按引导语核对前两项的归属
-/
def check_3ac8cd2d41a5_22 : Rule :=
  ⟨"在公共环境卫生方面，重点治理下列不文明行为", .member, "乱丢烟头、果皮、纸屑、塑料袋、口罩等废弃物，乱吐口香糖、槟榔渣、甘蔗渣等食物残渣，随地吐痰、便溺", "不按规定分类投放生活垃圾，随意倾倒、抛撒、堆放生活垃圾或者建筑垃圾，随意焚烧生活垃圾"⟩
theorem rule_3ac8cd2d41a5_22 (e : Evidence) (i : Position) :
    review check_3ac8cd2d41a5_22 e i = .listed ↔
    e.applies check_3ac8cd2d41a5_22 i (words check_3ac8cd2d41a5_22 i) = .yes ∧
    e.fact check_3ac8cd2d41a5_22 i (words check_3ac8cd2d41a5_22 i) = .yes :=
  positive_iff check_3ac8cd2d41a5_22 e i
example : tests check_3ac8cd2d41a5_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第二十三条（节选）　在交通出行方面，重点治理下列不文明行为：（一）驾驶机动车不按规定使用安全带，拨打接听手持电话、观看电视或者视频，行经斑马线不礼让行人，不规范使用灯光、喇叭，不为执行紧急任务的军车、警车、消防车、救护车、工程救险车让行，不按规定避让校车，随意变道、穿插和超车，违规载人、载物；（二）驾驶非机动车不按规定挂牌、佩戴头盔，不按照交通信号通行，超速，逆行，乱穿马路，违规载人、载物，违规加装遮阳棚等影响交通安全的设施；
按引导语核对前两项的归属
-/
def check_3ac8cd2d41a5_23 : Rule :=
  ⟨"在交通出行方面，重点治理下列不文明行为", .member, "驾驶机动车不按规定使用安全带，拨打接听手持电话、观看电视或者视频，行经斑马线不礼让行人，不规范使用灯光、喇叭，不为执行紧急任务的军车、警车、消防车、救护车、工程救险车让行，不按规定避让校车，随意变道、穿插和超车，违规载人、载物", "驾驶非机动车不按规定挂牌、佩戴头盔，不按照交通信号通行，超速，逆行，乱穿马路，违规载人、载物，违规加装遮阳棚等影响交通安全的设施"⟩
theorem rule_3ac8cd2d41a5_23 (e : Evidence) (i : Position) :
    review check_3ac8cd2d41a5_23 e i = .listed ↔
    e.applies check_3ac8cd2d41a5_23 i (words check_3ac8cd2d41a5_23 i) = .yes ∧
    e.fact check_3ac8cd2d41a5_23 i (words check_3ac8cd2d41a5_23 i) = .yes :=
  positive_iff check_3ac8cd2d41a5_23 e i
example : tests check_3ac8cd2d41a5_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第二十六条（节选）　在乡风文明方面，重点治理下列不文明行为：（一）向路边、沟渠、河塘、荒坡等公共场所或者区域随意丢弃病死畜禽尸体；（二）在承包耕地、场院、田间灌渠、溪流等地倾倒建筑垃圾或者弃置塑料泡沫、塑料袋、农药瓶、地膜等农业生产废弃物；
按引导语核对前两项的归属
-/
def check_3ac8cd2d41a5_26 : Rule :=
  ⟨"在乡风文明方面，重点治理下列不文明行为", .member, "向路边、沟渠、河塘、荒坡等公共场所或者区域随意丢弃病死畜禽尸体", "在承包耕地、场院、田间灌渠、溪流等地倾倒建筑垃圾或者弃置塑料泡沫、塑料袋、农药瓶、地膜等农业生产废弃物"⟩
theorem rule_3ac8cd2d41a5_26 (e : Evidence) (i : Position) :
    review check_3ac8cd2d41a5_26 e i = .listed ↔
    e.applies check_3ac8cd2d41a5_26 i (words check_3ac8cd2d41a5_26 i) = .yes ∧
    e.fact check_3ac8cd2d41a5_26 i (words check_3ac8cd2d41a5_26 i) = .yes :=
  positive_iff check_3ac8cd2d41a5_26 e i
example : tests check_3ac8cd2d41a5_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
