import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第二十一条（节选）　在乡村范围内活动的单位和个人应当自觉维护乡村清洁，禁止下列行为：（一）向公共场所、公路、乡村道路、田间地头、林地等丢弃动物尸体，弃置农药、化肥、饲料包装物和农用薄膜、育苗器具等农业废弃物，倾倒渣土、垃圾和其他废弃物；（二）向水库、河流、坝塘、沟渠等水体丢弃动物尸体，弃置农药、化肥、饲料包装物和农用薄膜、育苗器具等农业废弃物，排放粪便、污水，倾倒渣土、垃圾和其他废弃物；
按引导语核对前两项的归属
-/
def check_d0d36481cb91_21 : Rule :=
  ⟨"在乡村范围内活动的单位和个人应当自觉维护乡村清洁，禁止下列行为", .member, "向公共场所、公路、乡村道路、田间地头、林地等丢弃动物尸体，弃置农药、化肥、饲料包装物和农用薄膜、育苗器具等农业废弃物，倾倒渣土、垃圾和其他废弃物", "向水库、河流、坝塘、沟渠等水体丢弃动物尸体，弃置农药、化肥、饲料包装物和农用薄膜、育苗器具等农业废弃物，排放粪便、污水，倾倒渣土、垃圾和其他废弃物"⟩
theorem rule_d0d36481cb91_21 (e : Evidence) (i : Position) :
    review check_d0d36481cb91_21 e i = .listed ↔
    e.applies check_d0d36481cb91_21 i (words check_d0d36481cb91_21 i) = .yes ∧
    e.fact check_d0d36481cb91_21 i (words check_d0d36481cb91_21 i) = .yes :=
  positive_iff check_d0d36481cb91_21 e i
example : tests check_d0d36481cb91_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第四条（节选）　用于呈现城乡特色风貌的元素主要是：（一）《梅葛》、《查姆》、十月太阳历、火把节、赛装节、左脚舞、老虎笙、文字、图腾、图案、器具、纹饰纹样等彝族文化；（二）阔时节、花山节、泼水节、尝新节等本州世居民族文化；
按引导语核对前两项的归属
-/
def check_0425870c453e_4 : Rule :=
  ⟨"用于呈现城乡特色风貌的元素主要是", .member, "《梅葛》、《查姆》、十月太阳历、火把节、赛装节、左脚舞、老虎笙、文字、图腾、图案、器具、纹饰纹样等彝族文化", "阔时节、花山节、泼水节、尝新节等本州世居民族文化"⟩
theorem rule_0425870c453e_4 (e : Evidence) (i : Position) :
    review check_0425870c453e_4 e i = .listed ↔
    e.applies check_0425870c453e_4 i (words check_0425870c453e_4 i) = .yes ∧
    e.fact check_0425870c453e_4 i (words check_0425870c453e_4 i) = .yes :=
  positive_iff check_0425870c453e_4 e i
example : tests check_0425870c453e_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十五条（节选）　有下列行为之一的，由城市管理综合执法机构予以处罚:（一）违反第二十一条规定的,责令限期改正，可以处2000元以上1万元以下罚款；情节严重的，处1万元以上2万元以下罚款；造成损失的，依法承担赔偿责任；（二）违反第二十三条第二款规定的,责令限期改正，没收违法所得，对个人处2000元以上1万元以下罚款，对单位处1万元以上5万元以下罚款；
按引导语核对前两项的归属
-/
def check_64ed5c446ae3_55 : Rule :=
  ⟨"有下列行为之一的，由城市管理综合执法机构予以处罚", .member, "违反第二十一条规定的,责令限期改正，可以处2000元以上1万元以下罚款；情节严重的，处1万元以上2万元以下罚款；造成损失的，依法承担赔偿责任", "违反第二十三条第二款规定的,责令限期改正，没收违法所得，对个人处2000元以上1万元以下罚款，对单位处1万元以上5万元以下罚款"⟩
theorem rule_64ed5c446ae3_55 (e : Evidence) (i : Position) :
    review check_64ed5c446ae3_55 e i = .listed ↔
    e.applies check_64ed5c446ae3_55 i (words check_64ed5c446ae3_55 i) = .yes ∧
    e.fact check_64ed5c446ae3_55 i (words check_64ed5c446ae3_55 i) = .yes :=
  positive_iff check_64ed5c446ae3_55 e i
example : tests check_64ed5c446ae3_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十四条（节选）　倡导、鼓励下列文明出行行为：（一）有序乘坐公共交通工具，礼让老弱病残孕、携带婴幼儿和其他有需要的人员；（二）文明使用共享交通工具，遵守共享交通工具服务协议，规范用车、有序停放；
按引导语核对前两项的归属
-/
def check_5982e5ac7c04_14 : Rule :=
  ⟨"倡导、鼓励下列文明出行行为", .member, "有序乘坐公共交通工具，礼让老弱病残孕、携带婴幼儿和其他有需要的人员", "文明使用共享交通工具，遵守共享交通工具服务协议，规范用车、有序停放"⟩
theorem rule_5982e5ac7c04_14 (e : Evidence) (i : Position) :
    review check_5982e5ac7c04_14 e i = .listed ↔
    e.applies check_5982e5ac7c04_14 i (words check_5982e5ac7c04_14 i) = .yes ∧
    e.fact check_5982e5ac7c04_14 i (words check_5982e5ac7c04_14 i) = .yes :=
  positive_iff check_5982e5ac7c04_14 e i
example : tests check_5982e5ac7c04_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十六条（节选）　倡导、鼓励下列社区文明行为：（一）不在建（构）筑物的阳台外、窗外等公共空间吊挂物品，不在公共绿地、楼道和楼顶等公共区域堆放物品、种植农作物；（二）爱护公用设施设备，不在公共绿地、他人车位和车库门口停车，不妨碍小区道路通行；
按引导语核对前两项的归属
-/
def check_5982e5ac7c04_16 : Rule :=
  ⟨"倡导、鼓励下列社区文明行为", .member, "不在建（构）筑物的阳台外、窗外等公共空间吊挂物品，不在公共绿地、楼道和楼顶等公共区域堆放物品、种植农作物", "爱护公用设施设备，不在公共绿地、他人车位和车库门口停车，不妨碍小区道路通行"⟩
theorem rule_5982e5ac7c04_16 (e : Evidence) (i : Position) :
    review check_5982e5ac7c04_16 e i = .listed ↔
    e.applies check_5982e5ac7c04_16 i (words check_5982e5ac7c04_16 i) = .yes ∧
    e.fact check_5982e5ac7c04_16 i (words check_5982e5ac7c04_16 i) = .yes :=
  positive_iff check_5982e5ac7c04_16 e i
example : tests check_5982e5ac7c04_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十四条（节选）　下列区域应当划为保护区：（一）不稳定的河岸敏感区；（二）饮用水水源一级保护区；
按引导语核对前两项的归属
-/
def check_bb2e60a752e5_14 : Rule :=
  ⟨"下列区域应当划为保护区", .member, "不稳定的河岸敏感区", "饮用水水源一级保护区"⟩
theorem rule_bb2e60a752e5_14 (e : Evidence) (i : Position) :
    review check_bb2e60a752e5_14 e i = .listed ↔
    e.applies check_bb2e60a752e5_14 i (words check_bb2e60a752e5_14 i) = .yes ∧
    e.fact check_bb2e60a752e5_14 i (words check_bb2e60a752e5_14 i) = .yes :=
  positive_iff check_bb2e60a752e5_14 e i
example : tests check_bb2e60a752e5_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十五条（节选）　下列区域应当划为保留区：（一）河势变化剧烈、岸线开发利用条件较差，河道治理和河势调整方案尚未确定或者尚未实施等暂不具备开发利用条件的区域；虽具备开发利用条件，但经济社会发展水平相对较低，规划期内暂无开发利用需求的区域；（二）饮用水水源二级保护区；
按引导语核对前两项的归属
-/
def check_bb2e60a752e5_15 : Rule :=
  ⟨"下列区域应当划为保留区", .member, "河势变化剧烈、岸线开发利用条件较差，河道治理和河势调整方案尚未确定或者尚未实施等暂不具备开发利用条件的区域；虽具备开发利用条件，但经济社会发展水平相对较低，规划期内暂无开发利用需求的区域", "饮用水水源二级保护区"⟩
theorem rule_bb2e60a752e5_15 (e : Evidence) (i : Position) :
    review check_bb2e60a752e5_15 e i = .listed ↔
    e.applies check_bb2e60a752e5_15 i (words check_bb2e60a752e5_15 i) = .yes ∧
    e.fact check_bb2e60a752e5_15 i (words check_bb2e60a752e5_15 i) = .yes :=
  positive_iff check_bb2e60a752e5_15 e i
example : tests check_bb2e60a752e5_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十八条（节选）　河湖岸线开发利用区内禁止下列行为：（一）新建、改建、扩建化工园区和化工项目，以及违反生态环境准入清单规定的其他生产建设活动；（二）新建、改建、扩建尾矿库，但是以提升安全、生态环境保护水平为目的的改建除外；
按引导语核对前两项禁止事项
-/
def check_bb2e60a752e5_18 : Rule :=
  ⟨"河湖岸线开发利用区内禁止下列行为", .ban, "新建、改建、扩建化工园区和化工项目，以及违反生态环境准入清单规定的其他生产建设活动", "新建、改建、扩建尾矿库，但是以提升安全、生态环境保护水平为目的的改建除外"⟩
theorem rule_bb2e60a752e5_18 (e : Evidence) (i : Position) :
    review check_bb2e60a752e5_18 e i = .prohibited ↔
    e.applies check_bb2e60a752e5_18 i (words check_bb2e60a752e5_18 i) = .yes ∧
    e.fact check_bb2e60a752e5_18 i (words check_bb2e60a752e5_18 i) = .yes :=
  positive_iff check_bb2e60a752e5_18 e i
example : tests check_bb2e60a752e5_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十九条（节选）　河湖岸线控制利用区内除开发利用区禁止的行为外，还禁止下列行为：（一）除景观开发、绿化美化和堤顶道路等经依法批准外的项目开发；（二）在重要险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区、水土流失严重区新建、改建、扩建与岸线保护管理无关的建筑物、构筑物；
按引导语核对前两项的归属
-/
def check_bb2e60a752e5_19 : Rule :=
  ⟨"河湖岸线控制利用区内除开发利用区禁止的行为外，还禁止下列行为", .member, "除景观开发、绿化美化和堤顶道路等经依法批准外的项目开发", "在重要险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区、水土流失严重区新建、改建、扩建与岸线保护管理无关的建筑物、构筑物"⟩
theorem rule_bb2e60a752e5_19 (e : Evidence) (i : Position) :
    review check_bb2e60a752e5_19 e i = .listed ↔
    e.applies check_bb2e60a752e5_19 i (words check_bb2e60a752e5_19 i) = .yes ∧
    e.fact check_bb2e60a752e5_19 i (words check_bb2e60a752e5_19 i) = .yes :=
  positive_iff check_bb2e60a752e5_19 e i
example : tests check_bb2e60a752e5_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
