import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第二条（节选）　本条例所称行业协会，是指本市行政区域内同一行业经济组织以及与本行业有关的个人自愿组成，实行行业服务和自律管理的非营利性社会团体法人。
本法规术语与完整定义的双向比对
-/
def check_67a330f6da48_2 : Rule :=
  ⟨"行业协会", "本市行政区域内同一行业经济组织以及与本行业有关的个人自愿组成，实行行业服务和自律管理的非营利性社会团体法人"⟩
theorem rule_67a330f6da48_2 (e : Review) :
    assess check_67a330f6da48_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_67a330f6da48_2.term = .yes ∧
      ((e.description check_67a330f6da48_2.meaning = .yes ∧ e.usage check_67a330f6da48_2.term = .no) ∨
       (e.description check_67a330f6da48_2.meaning = .no ∧ e.usage check_67a330f6da48_2.term = .yes)) :=
  conflict_iff check_67a330f6da48_2 e
example : tests check_67a330f6da48_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第五十条（节选）　本条例所称功能照明，是指通过人工光以保障人们出行和户外活动安全为目的的照明。
本法规术语与完整定义的双向比对
-/
def check_40e31bcb6950_50 : Rule :=
  ⟨"功能照明", "通过人工光以保障人们出行和户外活动安全为目的的照明"⟩
theorem rule_40e31bcb6950_50 (e : Review) :
    assess check_40e31bcb6950_50 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_40e31bcb6950_50.term = .yes ∧
      ((e.description check_40e31bcb6950_50.meaning = .yes ∧ e.usage check_40e31bcb6950_50.term = .no) ∨
       (e.description check_40e31bcb6950_50.meaning = .no ∧ e.usage check_40e31bcb6950_50.term = .yes)) :=
  conflict_iff check_40e31bcb6950_50 e
example : tests check_40e31bcb6950_50 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第二条（节选）　本条例所称城市道路，是指城市供车辆、行人通行的，具有一定技术条件的快速路、主干路、次干路、支路、桥梁、隧道及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_c208b48f7dc5_2 : Rule :=
  ⟨"城市道路", "城市供车辆、行人通行的，具有一定技术条件的快速路、主干路、次干路、支路、桥梁、隧道及其附属设施"⟩
theorem rule_c208b48f7dc5_2 (e : Review) :
    assess check_c208b48f7dc5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c208b48f7dc5_2.term = .yes ∧
      ((e.description check_c208b48f7dc5_2.meaning = .yes ∧ e.usage check_c208b48f7dc5_2.term = .no) ∨
       (e.description check_c208b48f7dc5_2.meaning = .no ∧ e.usage check_c208b48f7dc5_2.term = .yes)) :=
  conflict_iff check_c208b48f7dc5_2 e
example : tests check_c208b48f7dc5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第二条（节选）　本条例所称建设工程，是指房屋建筑及其附属设施工程，与房屋建筑配套的线路、管道、设备安装、建筑装饰装修工程，道路建设、管道铺设等市政基础设施工程。
本法规术语与完整定义的双向比对
-/
def check_ba9e1a2068c9_2 : Rule :=
  ⟨"建设工程", "房屋建筑及其附属设施工程，与房屋建筑配套的线路、管道、设备安装、建筑装饰装修工程，道路建设、管道铺设等市政基础设施工程"⟩
theorem rule_ba9e1a2068c9_2 (e : Review) :
    assess check_ba9e1a2068c9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ba9e1a2068c9_2.term = .yes ∧
      ((e.description check_ba9e1a2068c9_2.meaning = .yes ∧ e.usage check_ba9e1a2068c9_2.term = .no) ∨
       (e.description check_ba9e1a2068c9_2.meaning = .no ∧ e.usage check_ba9e1a2068c9_2.term = .yes)) :=
  conflict_iff check_ba9e1a2068c9_2 e
example : tests check_ba9e1a2068c9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第三十条（节选）　本条例所称学校，是指本行政区域内所管辖的各级各类学校和其他教育机构，包括幼儿园、普通中小学、中等职业学校、特殊教育学校以及青少年宫（青少年活动中心）等其他教育机构。
本法规术语与完整定义的双向比对
-/
def check_a851c0dc8868_30 : Rule :=
  ⟨"学校", "本行政区域内所管辖的各级各类学校和其他教育机构，包括幼儿园、普通中小学、中等职业学校、特殊教育学校以及青少年宫（青少年活动中心）等其他教育机构"⟩
theorem rule_a851c0dc8868_30 (e : Review) :
    assess check_a851c0dc8868_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a851c0dc8868_30.term = .yes ∧
      ((e.description check_a851c0dc8868_30.meaning = .yes ∧ e.usage check_a851c0dc8868_30.term = .no) ∨
       (e.description check_a851c0dc8868_30.meaning = .no ∧ e.usage check_a851c0dc8868_30.term = .yes)) :=
  conflict_iff check_a851c0dc8868_30 e
example : tests check_a851c0dc8868_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第三条（节选）　本条例所称湿地，是指天然或者人工形成、常年或者季节性积水地带和水域，包括湖泊、河流、沼泽、库塘等湿地。
本法规术语与完整定义的双向比对
-/
def check_11af47361a40_3 : Rule :=
  ⟨"湿地", "天然或者人工形成、常年或者季节性积水地带和水域，包括湖泊、河流、沼泽、库塘等湿地"⟩
theorem rule_11af47361a40_3 (e : Review) :
    assess check_11af47361a40_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_11af47361a40_3.term = .yes ∧
      ((e.description check_11af47361a40_3.meaning = .yes ∧ e.usage check_11af47361a40_3.term = .no) ∨
       (e.description check_11af47361a40_3.meaning = .no ∧ e.usage check_11af47361a40_3.term = .yes)) :=
  conflict_iff check_11af47361a40_3 e
example : tests check_11af47361a40_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五十六条（节选）　本条例所称旧住宅小区，是指建成年代较早、失养失修失管、市政配套设施不完善、社区服务设施不健全、居民改造意愿强烈的住宅小区，具体范围由市、县级市人民政府确定并公布。
本法规术语与完整定义的双向比对
-/
def check_0ff0fc08b1af_56 : Rule :=
  ⟨"旧住宅小区", "建成年代较早、失养失修失管、市政配套设施不完善、社区服务设施不健全、居民改造意愿强烈的住宅小区，具体范围由市、县级市人民政府确定并公布"⟩
theorem rule_0ff0fc08b1af_56 (e : Review) :
    assess check_0ff0fc08b1af_56 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ff0fc08b1af_56.term = .yes ∧
      ((e.description check_0ff0fc08b1af_56.meaning = .yes ∧ e.usage check_0ff0fc08b1af_56.term = .no) ∨
       (e.description check_0ff0fc08b1af_56.meaning = .no ∧ e.usage check_0ff0fc08b1af_56.term = .yes)) :=
  conflict_iff check_0ff0fc08b1af_56 e
example : tests check_0ff0fc08b1af_56 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第二条（节选）　本条例所称蔬菜基地是指在本市行政区域基本农田保护区内划定的商品蔬菜生产耕地和蔬菜科研、技术推广、良种（苗）繁育场地。
本法规术语与完整定义的双向比对
-/
def check_94962c93f18d_2 : Rule :=
  ⟨"蔬菜基地", "在本市行政区域基本农田保护区内划定的商品蔬菜生产耕地和蔬菜科研、技术推广、良种（苗）繁育场地"⟩
theorem rule_94962c93f18d_2 (e : Review) :
    assess check_94962c93f18d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_94962c93f18d_2.term = .yes ∧
      ((e.description check_94962c93f18d_2.meaning = .yes ∧ e.usage check_94962c93f18d_2.term = .no) ∨
       (e.description check_94962c93f18d_2.meaning = .no ∧ e.usage check_94962c93f18d_2.term = .yes)) :=
  conflict_iff check_94962c93f18d_2 e
example : tests check_94962c93f18d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
