import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第三条（节选）　本条例所称城市大脑，是指由中枢、系统与平台、数字驾驶舱和应用场景等要素组成，以数据、算力、算法等为基础和支撑，运用大数据、云计算、区块链等新技术，推动全面、全程、全域实现城市治理体系和治理能力现代化的数字系统和现代城市基础设施。
本法规术语与完整定义的双向比对
-/
def check_83e7f351f0e9_3 : Rule :=
  ⟨"城市大脑", "由中枢、系统与平台、数字驾驶舱和应用场景等要素组成，以数据、算力、算法等为基础和支撑，运用大数据、云计算、区块链等新技术，推动全面、全程、全域实现城市治理体系和治理能力现代化的数字系统和现代城市基础设施"⟩
theorem rule_83e7f351f0e9_3 (e : Review) :
    assess check_83e7f351f0e9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_83e7f351f0e9_3.term = .yes ∧
      ((e.description check_83e7f351f0e9_3.meaning = .yes ∧ e.usage check_83e7f351f0e9_3.term = .no) ∨
       (e.description check_83e7f351f0e9_3.meaning = .no ∧ e.usage check_83e7f351f0e9_3.term = .yes)) :=
  conflict_iff check_83e7f351f0e9_3 e
example : tests check_83e7f351f0e9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第三十九条（节选）　本条例所称公园游园项目是指利用公园主要设施为游客提供独立的游乐、观赏等公园服务项目。
本法规术语与完整定义的双向比对
-/
def check_f8c0ebd8656b_39 : Rule :=
  ⟨"公园游园项目", "利用公园主要设施为游客提供独立的游乐、观赏等公园服务项目"⟩
theorem rule_f8c0ebd8656b_39 (e : Review) :
    assess check_f8c0ebd8656b_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f8c0ebd8656b_39.term = .yes ∧
      ((e.description check_f8c0ebd8656b_39.meaning = .yes ∧ e.usage check_f8c0ebd8656b_39.term = .no) ∨
       (e.description check_f8c0ebd8656b_39.meaning = .no ∧ e.usage check_f8c0ebd8656b_39.term = .yes)) :=
  conflict_iff check_f8c0ebd8656b_39 e
example : tests check_f8c0ebd8656b_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二条（节选）　本条例所称城市供水，是指城市公共供水、自建设施供水和深度净化管道供水。
本法规术语与完整定义的双向比对
-/
def check_0d59ff57251f_2 : Rule :=
  ⟨"城市供水", "城市公共供水、自建设施供水和深度净化管道供水"⟩
theorem rule_0d59ff57251f_2 (e : Review) :
    assess check_0d59ff57251f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0d59ff57251f_2.term = .yes ∧
      ((e.description check_0d59ff57251f_2.meaning = .yes ∧ e.usage check_0d59ff57251f_2.term = .no) ∨
       (e.description check_0d59ff57251f_2.meaning = .no ∧ e.usage check_0d59ff57251f_2.term = .yes)) :=
  conflict_iff check_0d59ff57251f_2 e
example : tests check_0d59ff57251f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第三条（节选）　本条例所称户外广告设施，是指利用建（构）筑物、场地、公共交通工具、低空飘浮物等载体设置的户外商业广告设施及公益宣传设施。
本法规术语与完整定义的双向比对
-/
def check_614877fca674_3 : Rule :=
  ⟨"户外广告设施", "利用建（构）筑物、场地、公共交通工具、低空飘浮物等载体设置的户外商业广告设施及公益宣传设施"⟩
theorem rule_614877fca674_3 (e : Review) :
    assess check_614877fca674_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_614877fca674_3.term = .yes ∧
      ((e.description check_614877fca674_3.meaning = .yes ∧ e.usage check_614877fca674_3.term = .no) ∨
       (e.description check_614877fca674_3.meaning = .no ∧ e.usage check_614877fca674_3.term = .yes)) :=
  conflict_iff check_614877fca674_3 e
example : tests check_614877fca674_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三条（节选）　本条例所称智慧经济，是指基于云计算、大数据、物联网、移动互联网等信息技术，以知识和数据为核心生产要素，以信息科技创新应用与产业间的协同发展为核心特征，具有自主性、创新性、协同性和可持续性的一种现代经济发展形态。
本法规术语与完整定义的双向比对
-/
def check_f7d7a0ce10e0_3 : Rule :=
  ⟨"智慧经济", "基于云计算、大数据、物联网、移动互联网等信息技术，以知识和数据为核心生产要素，以信息科技创新应用与产业间的协同发展为核心特征，具有自主性、创新性、协同性和可持续性的一种现代经济发展形态"⟩
theorem rule_f7d7a0ce10e0_3 (e : Review) :
    assess check_f7d7a0ce10e0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f7d7a0ce10e0_3.term = .yes ∧
      ((e.description check_f7d7a0ce10e0_3.meaning = .yes ∧ e.usage check_f7d7a0ce10e0_3.term = .no) ∨
       (e.description check_f7d7a0ce10e0_3.meaning = .no ∧ e.usage check_f7d7a0ce10e0_3.term = .yes)) :=
  conflict_iff check_f7d7a0ce10e0_3 e
example : tests check_f7d7a0ce10e0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第十四条（节选）　本条例所称信息基础设施是指通信网、广播电视网、互联网、公共大数据平台、云计算基础设施、智慧城市感知网络及其支持环境。
本法规术语与完整定义的双向比对
-/
def check_f7d7a0ce10e0_14 : Rule :=
  ⟨"信息基础设施", "通信网、广播电视网、互联网、公共大数据平台、云计算基础设施、智慧城市感知网络及其支持环境"⟩
theorem rule_f7d7a0ce10e0_14 (e : Review) :
    assess check_f7d7a0ce10e0_14 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f7d7a0ce10e0_14.term = .yes ∧
      ((e.description check_f7d7a0ce10e0_14.meaning = .yes ∧ e.usage check_f7d7a0ce10e0_14.term = .no) ∨
       (e.description check_f7d7a0ce10e0_14.meaning = .no ∧ e.usage check_f7d7a0ce10e0_14.term = .yes)) :=
  conflict_iff check_f7d7a0ce10e0_14 e
example : tests check_f7d7a0ce10e0_14 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第二条（节选）　本条例所称的西湖龙井茶基地，是指杭州市西湖区东起虎跑、茅家埠，西至杨府庙、龙门坎、何家村，南起社井、浮山，北至老东岳、金鱼井的范围内，由市人民政府划定予以保护的茶地。
本法规术语与完整定义的双向比对
-/
def check_175d35d3724c_2 : Rule :=
  ⟨"西湖龙井茶基地", "杭州市西湖区东起虎跑、茅家埠，西至杨府庙、龙门坎、何家村，南起社井、浮山，北至老东岳、金鱼井的范围内，由市人民政府划定予以保护的茶地"⟩
theorem rule_175d35d3724c_2 (e : Review) :
    assess check_175d35d3724c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_175d35d3724c_2.term = .yes ∧
      ((e.description check_175d35d3724c_2.meaning = .yes ∧ e.usage check_175d35d3724c_2.term = .no) ∨
       (e.description check_175d35d3724c_2.meaning = .no ∧ e.usage check_175d35d3724c_2.term = .yes)) :=
  conflict_iff check_175d35d3724c_2 e
example : tests check_175d35d3724c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第二条（节选）　本条例所称家庭成员，是指配偶、父母、子女以及其他共同生活的家庭组成人员。
本法规术语与完整定义的双向比对
-/
def check_2b9df8162897_2 : Rule :=
  ⟨"家庭成员", "配偶、父母、子女以及其他共同生活的家庭组成人员"⟩
theorem rule_2b9df8162897_2 (e : Review) :
    assess check_2b9df8162897_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2b9df8162897_2.term = .yes ∧
      ((e.description check_2b9df8162897_2.meaning = .yes ∧ e.usage check_2b9df8162897_2.term = .no) ∨
       (e.description check_2b9df8162897_2.meaning = .no ∧ e.usage check_2b9df8162897_2.term = .yes)) :=
  conflict_iff check_2b9df8162897_2 e
example : tests check_2b9df8162897_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
