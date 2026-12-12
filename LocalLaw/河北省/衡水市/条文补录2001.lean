import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第十一条（节选）　责任人应当履行下列城市市容和环境卫生责任：（一）保持市容整洁有序，无乱设摊点、乱设台阶、乱堆放、乱搭建、乱张贴、乱刻画、乱停车、乱吊挂晾晒，无店外占道加工、经营或者展示商品等行为；（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、痰迹、废弃物，及时清除积水、积雪、积冰；（三）维护建（构）筑物外墙、门店招牌、绿化设施、环境卫生设施、城市照明设施等整洁、完好；（四）其他应当履行的城市市容和环境卫生责任。
清单义务适用
-/
def check_9967c2792ecc_11 : Rule := ⟨.duty, "责任人应当履行下列城市市容和环境卫生责任：", ["保持市容整洁有序，无乱设摊点、乱设台阶、乱堆放、乱搭建、乱张贴、乱刻画、乱停车、乱吊挂晾晒，无店外占道加工、经营或者展示商品等行为", "保持环境卫生整洁，无暴露垃圾、粪便、污水、痰迹、废弃物，及时清除积水、积雪、积冰", "维护建（构）筑物外墙、门店招牌、绿化设施、环境卫生设施、城市照明设施等整洁、完好", "其他应当履行的城市市容和环境卫生责任"]⟩
theorem rule_9967c2792ecc_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_9967c2792ecc_11.items[k]? = some s) (a : eligible e s) :
    review check_9967c2792ecc_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9967c2792ecc_11 e k s h a
example : tests check_9967c2792ecc_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第十三条（节选）　海绵城市建设应当达到以下要求：（一）城市防洪排涝能力提升，设施逐步完善，城市易涝点消除；（二）雨水年径流总量控制率符合规划要求，雨水积存、蓄滞、收集、净化、利用能力提高；（三）城市建设过程中因地制宜实施雨污分流，有效控制污染物入河污染，消除城市黑臭水体；（四）自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解；（五）国家和省对海绵城市建设的其他要求。
清单义务适用
-/
def check_a9f786702985_13 : Rule := ⟨.duty, "海绵城市建设应当达到以下要求：", ["城市防洪排涝能力提升，设施逐步完善，城市易涝点消除", "雨水年径流总量控制率符合规划要求，雨水积存、蓄滞、收集、净化、利用能力提高", "城市建设过程中因地制宜实施雨污分流，有效控制污染物入河污染，消除城市黑臭水体", "自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解", "国家和省对海绵城市建设的其他要求"]⟩
theorem rule_a9f786702985_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9f786702985_13.items[k]? = some s) (a : eligible e s) :
    review check_a9f786702985_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a9f786702985_13 e k s h a
example : tests check_a9f786702985_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第十四条（节选）　农村人居环境治理应当符合以下标准：（一）路边、河边、桥边等公共环境无暴露的生活垃圾和建筑废弃物；（二）河道、水塘、水沟等水体无漂浮垃圾；（三）墙壁、门面、电线杆、树木等无乱贴乱画；（四）庭院内外卫生整洁，无乱堆乱放；（五）使用卫生厕所；（六）畜禽实行圈养，无散养畜禽，配置畜禽粪污收集设施；（七）主要道路路面通畅、硬化，无乱搭乱建；（八）法律、法规规定的其他农村人居环境治理标准。
清单义务适用
-/
def check_2373aea15ba2_14 : Rule := ⟨.duty, "农村人居环境治理应当符合以下标准：", ["路边、河边、桥边等公共环境无暴露的生活垃圾和建筑废弃物", "河道、水塘、水沟等水体无漂浮垃圾", "墙壁、门面、电线杆、树木等无乱贴乱画", "庭院内外卫生整洁，无乱堆乱放", "使用卫生厕所", "畜禽实行圈养，无散养畜禽，配置畜禽粪污收集设施", "主要道路路面通畅、硬化，无乱搭乱建", "法律、法规规定的其他农村人居环境治理标准"]⟩
theorem rule_2373aea15ba2_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_2373aea15ba2_14.items[k]? = some s) (a : eligible e s) :
    review check_2373aea15ba2_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2373aea15ba2_14 e k s h a
example : tests check_2373aea15ba2_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
