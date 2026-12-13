import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三条（节选）　本条例所称开发区是指经国务院批准的国家级经济开发区。
本法规术语与完整定义的双向比对
-/
def check_71aceb39468a_3 : Rule :=
  ⟨"开发区", "经国务院批准的国家级经济开发区"⟩
theorem rule_71aceb39468a_3 (e : Review) :
    assess check_71aceb39468a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_71aceb39468a_3.term = .yes ∧
      ((e.description check_71aceb39468a_3.meaning = .yes ∧ e.usage check_71aceb39468a_3.term = .no) ∨
       (e.description check_71aceb39468a_3.meaning = .no ∧ e.usage check_71aceb39468a_3.term = .yes)) :=
  conflict_iff check_71aceb39468a_3 e
example : tests check_71aceb39468a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第三条（节选）　本办法所称代表议案，是指自治区人民代表大会十名以上的代表联名，向自治区人民代表大会提出属于自治区人民代表大会及其常务委员会职权范围内的议事原案。
本法规术语与完整定义的双向比对
-/
def check_3f47d77c3759_3 : Rule :=
  ⟨"代表议案", "自治区人民代表大会十名以上的代表联名，向自治区人民代表大会提出属于自治区人民代表大会及其常务委员会职权范围内的议事原案"⟩
theorem rule_3f47d77c3759_3 (e : Review) :
    assess check_3f47d77c3759_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f47d77c3759_3.term = .yes ∧
      ((e.description check_3f47d77c3759_3.meaning = .yes ∧ e.usage check_3f47d77c3759_3.term = .no) ∨
       (e.description check_3f47d77c3759_3.meaning = .no ∧ e.usage check_3f47d77c3759_3.term = .yes)) :=
  conflict_iff check_3f47d77c3759_3 e
example : tests check_3f47d77c3759_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二条（节选）　本条例所称政务服务，是指行政机关为自然人、法人和非法人组织依法办理政务服务事项的活动。
本法规术语与完整定义的双向比对
-/
def check_cd4ddf46377b_2 : Rule :=
  ⟨"政务服务", "行政机关为自然人、法人和非法人组织依法办理政务服务事项的活动"⟩
theorem rule_cd4ddf46377b_2 (e : Review) :
    assess check_cd4ddf46377b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cd4ddf46377b_2.term = .yes ∧
      ((e.description check_cd4ddf46377b_2.meaning = .yes ∧ e.usage check_cd4ddf46377b_2.term = .no) ∨
       (e.description check_cd4ddf46377b_2.meaning = .no ∧ e.usage check_cd4ddf46377b_2.term = .yes)) :=
  conflict_iff check_cd4ddf46377b_2 e
example : tests check_cd4ddf46377b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第三条（节选）　本条例所称新型墙体材料，是指具有资源综合利用、节约土地和能源、环境保护等特性、符合国家产业政策的墙体材料。
本法规术语与完整定义的双向比对
-/
def check_81bfcdd69b4b_3 : Rule :=
  ⟨"新型墙体材料", "具有资源综合利用、节约土地和能源、环境保护等特性、符合国家产业政策的墙体材料"⟩
theorem rule_81bfcdd69b4b_3 (e : Review) :
    assess check_81bfcdd69b4b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_81bfcdd69b4b_3.term = .yes ∧
      ((e.description check_81bfcdd69b4b_3.meaning = .yes ∧ e.usage check_81bfcdd69b4b_3.term = .no) ∨
       (e.description check_81bfcdd69b4b_3.meaning = .no ∧ e.usage check_81bfcdd69b4b_3.term = .yes)) :=
  conflict_iff check_81bfcdd69b4b_3 e
example : tests check_81bfcdd69b4b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第四十六条（节选）　本条例所称信息化，是指充分利用信息技术，开发利用信息资源，促进信息交流和知识共享，提高经济增长质量，推动经济社会发展转型的进程。
本法规术语与完整定义的双向比对
-/
def check_1ac8ba9c4060_46 : Rule :=
  ⟨"信息化", "充分利用信息技术，开发利用信息资源，促进信息交流和知识共享，提高经济增长质量，推动经济社会发展转型的进程"⟩
theorem rule_1ac8ba9c4060_46 (e : Review) :
    assess check_1ac8ba9c4060_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1ac8ba9c4060_46.term = .yes ∧
      ((e.description check_1ac8ba9c4060_46.meaning = .yes ∧ e.usage check_1ac8ba9c4060_46.term = .no) ∨
       (e.description check_1ac8ba9c4060_46.meaning = .no ∧ e.usage check_1ac8ba9c4060_46.term = .yes)) :=
  conflict_iff check_1ac8ba9c4060_46 e
example : tests check_1ac8ba9c4060_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三条（节选）　本条例所称公路建设工程，是指新建、改建、扩建公路及其附属设施等工程。
本法规术语与完整定义的双向比对
-/
def check_296239ff5565_3 : Rule :=
  ⟨"公路建设工程", "新建、改建、扩建公路及其附属设施等工程"⟩
theorem rule_296239ff5565_3 (e : Review) :
    assess check_296239ff5565_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_296239ff5565_3.term = .yes ∧
      ((e.description check_296239ff5565_3.meaning = .yes ∧ e.usage check_296239ff5565_3.term = .no) ∨
       (e.description check_296239ff5565_3.meaning = .no ∧ e.usage check_296239ff5565_3.term = .yes)) :=
  conflict_iff check_296239ff5565_3 e
example : tests check_296239ff5565_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三条（节选）　本条例所称农业机械化，是指运用先进适用的农业机械装备农林牧渔业，改善农林牧渔业生产经营条件，不断提高农林牧渔业的生产技术和经济效益的过程。
本法规术语与完整定义的双向比对
-/
def check_1feeab2ab626_3 : Rule :=
  ⟨"农业机械化", "运用先进适用的农业机械装备农林牧渔业，改善农林牧渔业生产经营条件，不断提高农林牧渔业的生产技术和经济效益的过程"⟩
theorem rule_1feeab2ab626_3 (e : Review) :
    assess check_1feeab2ab626_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1feeab2ab626_3.term = .yes ∧
      ((e.description check_1feeab2ab626_3.meaning = .yes ∧ e.usage check_1feeab2ab626_3.term = .no) ∨
       (e.description check_1feeab2ab626_3.meaning = .no ∧ e.usage check_1feeab2ab626_3.term = .yes)) :=
  conflict_iff check_1feeab2ab626_3 e
example : tests check_1feeab2ab626_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_b1ab13f06661_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_b1ab13f06661_2 (e : Review) :
    assess check_b1ab13f06661_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b1ab13f06661_2.term = .yes ∧
      ((e.description check_b1ab13f06661_2.meaning = .yes ∧ e.usage check_b1ab13f06661_2.term = .no) ∨
       (e.description check_b1ab13f06661_2.meaning = .no ∧ e.usage check_b1ab13f06661_2.term = .yes)) :=
  conflict_iff check_b1ab13f06661_2 e
example : tests check_b1ab13f06661_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第三条（节选）　本条例所称农村集体经济组织，是指乡（镇）、村、村民小组农民以生产资料集体所有的形式组成，实行独立核算、自负盈亏的社区性经济实体。
本法规术语与完整定义的双向比对
-/
def check_381786643e01_3 : Rule :=
  ⟨"农村集体经济组织", "乡（镇）、村、村民小组农民以生产资料集体所有的形式组成，实行独立核算、自负盈亏的社区性经济实体"⟩
theorem rule_381786643e01_3 (e : Review) :
    assess check_381786643e01_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_381786643e01_3.term = .yes ∧
      ((e.description check_381786643e01_3.meaning = .yes ∧ e.usage check_381786643e01_3.term = .no) ∨
       (e.description check_381786643e01_3.meaning = .no ∧ e.usage check_381786643e01_3.term = .yes)) :=
  conflict_iff check_381786643e01_3 e
example : tests check_381786643e01_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二条（节选）　本条例所称南疆地区是指喀什地区、和田地区、阿克苏地区、克孜勒苏柯尔克孜自治州。
本法规术语与完整定义的双向比对
-/
def check_b0c8c12349de_2 : Rule :=
  ⟨"南疆地区", "喀什地区、和田地区、阿克苏地区、克孜勒苏柯尔克孜自治州"⟩
theorem rule_b0c8c12349de_2 (e : Review) :
    assess check_b0c8c12349de_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b0c8c12349de_2.term = .yes ∧
      ((e.description check_b0c8c12349de_2.meaning = .yes ∧ e.usage check_b0c8c12349de_2.term = .no) ∨
       (e.description check_b0c8c12349de_2.meaning = .no ∧ e.usage check_b0c8c12349de_2.term = .yes)) :=
  conflict_iff check_b0c8c12349de_2 e
example : tests check_b0c8c12349de_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三条（节选）　本条例所称极端化，是指受极端主义影响，渲染偏激的宗教思想观念，排斥、干预正常生产、生活的言论和行为。
本法规术语与完整定义的双向比对
-/
def check_5d58f533b518_3 : Rule :=
  ⟨"极端化", "受极端主义影响，渲染偏激的宗教思想观念，排斥、干预正常生产、生活的言论和行为"⟩
theorem rule_5d58f533b518_3 (e : Review) :
    assess check_5d58f533b518_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5d58f533b518_3.term = .yes ∧
      ((e.description check_5d58f533b518_3.meaning = .yes ∧ e.usage check_5d58f533b518_3.term = .no) ∨
       (e.description check_5d58f533b518_3.meaning = .no ∧ e.usage check_5d58f533b518_3.term = .yes)) :=
  conflict_iff check_5d58f533b518_3 e
example : tests check_5d58f533b518_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二条（节选）　本条例所称发展规划，是指县级以上人民政府及其有关部门对一定时期、范围内的国民经济和社会发展的战略谋划与总体部署。
本法规术语与完整定义的双向比对
-/
def check_5d7268523e8a_2 : Rule :=
  ⟨"发展规划", "县级以上人民政府及其有关部门对一定时期、范围内的国民经济和社会发展的战略谋划与总体部署"⟩
theorem rule_5d7268523e8a_2 (e : Review) :
    assess check_5d7268523e8a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5d7268523e8a_2.term = .yes ∧
      ((e.description check_5d7268523e8a_2.meaning = .yes ∧ e.usage check_5d7268523e8a_2.term = .no) ∨
       (e.description check_5d7268523e8a_2.meaning = .no ∧ e.usage check_5d7268523e8a_2.term = .yes)) :=
  conflict_iff check_5d7268523e8a_2 e
example : tests check_5d7268523e8a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
本法规术语与完整定义的双向比对
-/
def check_4a59f2d6ac94_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动"⟩
theorem rule_4a59f2d6ac94_3 (e : Review) :
    assess check_4a59f2d6ac94_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4a59f2d6ac94_3.term = .yes ∧
      ((e.description check_4a59f2d6ac94_3.meaning = .yes ∧ e.usage check_4a59f2d6ac94_3.term = .no) ∨
       (e.description check_4a59f2d6ac94_3.meaning = .no ∧ e.usage check_4a59f2d6ac94_3.term = .yes)) :=
  conflict_iff check_4a59f2d6ac94_3 e
example : tests check_4a59f2d6ac94_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二条（节选）　本条例所称商品交易市场，是指有固定场所和设施，有若干经营者入场实行集中、公开交易生产资料、生活资料的公共交易场所。
本法规术语与完整定义的双向比对
-/
def check_d1a373923578_2 : Rule :=
  ⟨"商品交易市场", "有固定场所和设施，有若干经营者入场实行集中、公开交易生产资料、生活资料的公共交易场所"⟩
theorem rule_d1a373923578_2 (e : Review) :
    assess check_d1a373923578_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d1a373923578_2.term = .yes ∧
      ((e.description check_d1a373923578_2.meaning = .yes ∧ e.usage check_d1a373923578_2.term = .no) ∨
       (e.description check_d1a373923578_2.meaning = .no ∧ e.usage check_d1a373923578_2.term = .yes)) :=
  conflict_iff check_d1a373923578_2 e
example : tests check_d1a373923578_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第二条（节选）　本条例所称国家建设项目是指以国有资产投资或者国有资产控股进行的基本建设项目和技术改造项目。
本法规术语与完整定义的双向比对
-/
def check_4d7b8990ed61_2 : Rule :=
  ⟨"国家建设项目", "以国有资产投资或者国有资产控股进行的基本建设项目和技术改造项目"⟩
theorem rule_4d7b8990ed61_2 (e : Review) :
    assess check_4d7b8990ed61_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d7b8990ed61_2.term = .yes ∧
      ((e.description check_4d7b8990ed61_2.meaning = .yes ∧ e.usage check_4d7b8990ed61_2.term = .no) ∨
       (e.description check_4d7b8990ed61_2.meaning = .no ∧ e.usage check_4d7b8990ed61_2.term = .yes)) :=
  conflict_iff check_4d7b8990ed61_2 e
example : tests check_4d7b8990ed61_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二条（节选）　本条例所称地下水资源是指埋藏于地表以下可利用或者有可能被利用的水源（含地热水、矿泉水、卤水等）。
本法规术语与完整定义的双向比对
-/
def check_3eeed51b503f_2 : Rule :=
  ⟨"地下水资源", "埋藏于地表以下可利用或者有可能被利用的水源（含地热水、矿泉水、卤水等）"⟩
theorem rule_3eeed51b503f_2 (e : Review) :
    assess check_3eeed51b503f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3eeed51b503f_2.term = .yes ∧
      ((e.description check_3eeed51b503f_2.meaning = .yes ∧ e.usage check_3eeed51b503f_2.term = .no) ∨
       (e.description check_3eeed51b503f_2.meaning = .no ∧ e.usage check_3eeed51b503f_2.term = .yes)) :=
  conflict_iff check_3eeed51b503f_2 e
example : tests check_3eeed51b503f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三条（节选）　本条例所称房屋权属登记，是指房屋权属登记主管部门依当事人申请或者依职权，对房屋所有权和他项权的设立、转移、变更、预告、注销等进行记载、公示的行为。
本法规术语与完整定义的双向比对
-/
def check_9305dbd0e8f0_3 : Rule :=
  ⟨"房屋权属登记", "房屋权属登记主管部门依当事人申请或者依职权，对房屋所有权和他项权的设立、转移、变更、预告、注销等进行记载、公示的行为"⟩
theorem rule_9305dbd0e8f0_3 (e : Review) :
    assess check_9305dbd0e8f0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9305dbd0e8f0_3.term = .yes ∧
      ((e.description check_9305dbd0e8f0_3.meaning = .yes ∧ e.usage check_9305dbd0e8f0_3.term = .no) ∨
       (e.description check_9305dbd0e8f0_3.meaning = .no ∧ e.usage check_9305dbd0e8f0_3.term = .yes)) :=
  conflict_iff check_9305dbd0e8f0_3 e
example : tests check_9305dbd0e8f0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三条（节选）　本办法所称中小企业，是指依法设立并符合国家中小企业划分标准的中型企业、小型企业和微型企业。
本法规术语与完整定义的双向比对
-/
def check_161f631e2ab9_3 : Rule :=
  ⟨"中小企业", "依法设立并符合国家中小企业划分标准的中型企业、小型企业和微型企业"⟩
theorem rule_161f631e2ab9_3 (e : Review) :
    assess check_161f631e2ab9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_161f631e2ab9_3.term = .yes ∧
      ((e.description check_161f631e2ab9_3.meaning = .yes ∧ e.usage check_161f631e2ab9_3.term = .no) ∨
       (e.description check_161f631e2ab9_3.meaning = .no ∧ e.usage check_161f631e2ab9_3.term = .yes)) :=
  conflict_iff check_161f631e2ab9_3 e
example : tests check_161f631e2ab9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三条（节选）　本办法所称农民专业合作社，是指在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
本法规术语与完整定义的双向比对
-/
def check_1bb28c7ffae0_3 : Rule :=
  ⟨"农民专业合作社", "在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织"⟩
theorem rule_1bb28c7ffae0_3 (e : Review) :
    assess check_1bb28c7ffae0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1bb28c7ffae0_3.term = .yes ∧
      ((e.description check_1bb28c7ffae0_3.meaning = .yes ∧ e.usage check_1bb28c7ffae0_3.term = .no) ∨
       (e.description check_1bb28c7ffae0_3.meaning = .no ∧ e.usage check_1bb28c7ffae0_3.term = .yes)) :=
  conflict_iff check_1bb28c7ffae0_3 e
example : tests check_1bb28c7ffae0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二条（节选）　本条例所称建筑市场，是指土木建筑、管线设备安装、建筑装饰装修等工程勘察、设计、施工的承发包、中介服务等建设经营活动及场所。
本法规术语与完整定义的双向比对
-/
def check_3ed6fe051900_2 : Rule :=
  ⟨"建筑市场", "土木建筑、管线设备安装、建筑装饰装修等工程勘察、设计、施工的承发包、中介服务等建设经营活动及场所"⟩
theorem rule_3ed6fe051900_2 (e : Review) :
    assess check_3ed6fe051900_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3ed6fe051900_2.term = .yes ∧
      ((e.description check_3ed6fe051900_2.meaning = .yes ∧ e.usage check_3ed6fe051900_2.term = .no) ∨
       (e.description check_3ed6fe051900_2.meaning = .no ∧ e.usage check_3ed6fe051900_2.term = .yes)) :=
  conflict_iff check_3ed6fe051900_2 e
example : tests check_3ed6fe051900_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二条（节选）　本条例所称未成年人是指未满十八周岁的公民。
本法规术语与完整定义的双向比对
-/
def check_5206f77c34a1_2 : Rule :=
  ⟨"未成年人", "未满十八周岁的公民"⟩
theorem rule_5206f77c34a1_2 (e : Review) :
    assess check_5206f77c34a1_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5206f77c34a1_2.term = .yes ∧
      ((e.description check_5206f77c34a1_2.meaning = .yes ∧ e.usage check_5206f77c34a1_2.term = .no) ∨
       (e.description check_5206f77c34a1_2.meaning = .no ∧ e.usage check_5206f77c34a1_2.term = .yes)) :=
  conflict_iff check_5206f77c34a1_2 e
example : tests check_5206f77c34a1_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三条（节选）　本条例所称气候资源，是指能被人类生产生活利用的太阳光照、云水、大气成分、热量、风等自然物质和能量。
本法规术语与完整定义的双向比对
-/
def check_23e9330b4222_3 : Rule :=
  ⟨"气候资源", "能被人类生产生活利用的太阳光照、云水、大气成分、热量、风等自然物质和能量"⟩
theorem rule_23e9330b4222_3 (e : Review) :
    assess check_23e9330b4222_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_23e9330b4222_3.term = .yes ∧
      ((e.description check_23e9330b4222_3.meaning = .yes ∧ e.usage check_23e9330b4222_3.term = .no) ∨
       (e.description check_23e9330b4222_3.meaning = .no ∧ e.usage check_23e9330b4222_3.term = .yes)) :=
  conflict_iff check_23e9330b4222_3 e
example : tests check_23e9330b4222_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第三条（节选）　本条例所称玛纳斯非物质文化遗产是指以柯尔克孜族英雄玛纳斯故事为核心内容的韵文史诗，以及与之产生、流传、发展密切相关的各种传统文化表现形式、实物、场所等。
本法规术语与完整定义的双向比对
-/
def check_f1681b35eb3d_3 : Rule :=
  ⟨"玛纳斯非物质文化遗产", "以柯尔克孜族英雄玛纳斯故事为核心内容的韵文史诗，以及与之产生、流传、发展密切相关的各种传统文化表现形式、实物、场所等"⟩
theorem rule_f1681b35eb3d_3 (e : Review) :
    assess check_f1681b35eb3d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f1681b35eb3d_3.term = .yes ∧
      ((e.description check_f1681b35eb3d_3.meaning = .yes ∧ e.usage check_f1681b35eb3d_3.term = .no) ∨
       (e.description check_f1681b35eb3d_3.meaning = .no ∧ e.usage check_f1681b35eb3d_3.term = .yes)) :=
  conflict_iff check_f1681b35eb3d_3 e
example : tests check_f1681b35eb3d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会、经济活动中履行法定义务和约定义务的状态。
本法规术语与完整定义的双向比对
-/
def check_e1a22fb29741_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会、经济活动中履行法定义务和约定义务的状态"⟩
theorem rule_e1a22fb29741_3 (e : Review) :
    assess check_e1a22fb29741_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e1a22fb29741_3.term = .yes ∧
      ((e.description check_e1a22fb29741_3.meaning = .yes ∧ e.usage check_e1a22fb29741_3.term = .no) ∨
       (e.description check_e1a22fb29741_3.meaning = .no ∧ e.usage check_e1a22fb29741_3.term = .yes)) :=
  conflict_iff check_e1a22fb29741_3 e
example : tests check_e1a22fb29741_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二条（节选）　本条例所称老年人，是指自治区行政区域内六十周岁以上的公民。
本法规术语与完整定义的双向比对
-/
def check_5483536fd485_2 : Rule :=
  ⟨"老年人", "自治区行政区域内六十周岁以上的公民"⟩
theorem rule_5483536fd485_2 (e : Review) :
    assess check_5483536fd485_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5483536fd485_2.term = .yes ∧
      ((e.description check_5483536fd485_2.meaning = .yes ∧ e.usage check_5483536fd485_2.term = .no) ∨
       (e.description check_5483536fd485_2.meaning = .no ∧ e.usage check_5483536fd485_2.term = .yes)) :=
  conflict_iff check_5483536fd485_2 e
example : tests check_5483536fd485_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三条（节选）　本条例所称的行政执法监督，是指上级人民政府对下级人民政府、县级以上人民政府对所属工作部门（含直属机构，下同）、上级工作部门对下级工作部门行政执法工作的监督。
本法规术语与完整定义的双向比对
-/
def check_a1852eeacfb2_3 : Rule :=
  ⟨"行政执法监督", "上级人民政府对下级人民政府、县级以上人民政府对所属工作部门（含直属机构，下同）、上级工作部门对下级工作部门行政执法工作的监督"⟩
theorem rule_a1852eeacfb2_3 (e : Review) :
    assess check_a1852eeacfb2_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a1852eeacfb2_3.term = .yes ∧
      ((e.description check_a1852eeacfb2_3.meaning = .yes ∧ e.usage check_a1852eeacfb2_3.term = .no) ∨
       (e.description check_a1852eeacfb2_3.meaning = .no ∧ e.usage check_a1852eeacfb2_3.term = .yes)) :=
  conflict_iff check_a1852eeacfb2_3 e
example : tests check_a1852eeacfb2_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第三条（节选）　本条例所称的网络传播虚假信息是指通过文字、图片、音频和视频等形式,编造虚假信息在网络上传播，或者明知是虚假信息，故意在网络上传播，扰乱社会秩序的行为。
本法规术语与完整定义的双向比对
-/
def check_9f36dea8153e_3 : Rule :=
  ⟨"网络传播虚假信息", "通过文字、图片、音频和视频等形式,编造虚假信息在网络上传播，或者明知是虚假信息，故意在网络上传播，扰乱社会秩序的行为"⟩
theorem rule_9f36dea8153e_3 (e : Review) :
    assess check_9f36dea8153e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9f36dea8153e_3.term = .yes ∧
      ((e.description check_9f36dea8153e_3.meaning = .yes ∧ e.usage check_9f36dea8153e_3.term = .no) ∨
       (e.description check_9f36dea8153e_3.meaning = .no ∧ e.usage check_9f36dea8153e_3.term = .yes)) :=
  conflict_iff check_9f36dea8153e_3 e
example : tests check_9f36dea8153e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三条（节选）　本条例所称集体协商，是指用人单位与职工方就劳动关系有关事项进行平等商谈的行为。
本法规术语与完整定义的双向比对
-/
def check_505ecf508649_3 : Rule :=
  ⟨"集体协商", "用人单位与职工方就劳动关系有关事项进行平等商谈的行为"⟩
theorem rule_505ecf508649_3 (e : Review) :
    assess check_505ecf508649_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_505ecf508649_3.term = .yes ∧
      ((e.description check_505ecf508649_3.meaning = .yes ∧ e.usage check_505ecf508649_3.term = .no) ∨
       (e.description check_505ecf508649_3.meaning = .no ∧ e.usage check_505ecf508649_3.term = .yes)) :=
  conflict_iff check_505ecf508649_3 e
example : tests check_505ecf508649_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三条（节选）　本条例所称食品小作坊，是指有固定生产加工场所，从业人员少，生产加工规模小，生产条件和工艺技术简单，从事低风险、传统型食品生产加工活动的生产者。
本法规术语与完整定义的双向比对
-/
def check_60dd0b435128_3 : Rule :=
  ⟨"食品小作坊", "有固定生产加工场所，从业人员少，生产加工规模小，生产条件和工艺技术简单，从事低风险、传统型食品生产加工活动的生产者"⟩
theorem rule_60dd0b435128_3 (e : Review) :
    assess check_60dd0b435128_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_60dd0b435128_3.term = .yes ∧
      ((e.description check_60dd0b435128_3.meaning = .yes ∧ e.usage check_60dd0b435128_3.term = .no) ∨
       (e.description check_60dd0b435128_3.meaning = .no ∧ e.usage check_60dd0b435128_3.term = .yes)) :=
  conflict_iff check_60dd0b435128_3 e
example : tests check_60dd0b435128_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
