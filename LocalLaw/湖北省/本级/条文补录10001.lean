import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三条（节选）　自贸试验区应当坚持改革引领、开放先导、创新驱动、产业聚集、绿色发展，建立与国际投资贸易规则相衔接的制度体系，建设战略性新兴产业和高技术产业集聚区、全面改革开放试验田、内陆对外开放新高地，在实施中部崛起战略和推进长江经济带发展中发挥示范作用。
义务限定核对·原则要求
-/
def check_42a3bf1a96dd_3 : Rule :=
  ⟨"自贸试验区应当", .principle, "坚持改革引领、开放先导、创新驱动、产业聚集、绿色发展，建立与国际投资贸易规则相衔接的制度体系，建设战略性新兴产业和高技术产业集聚区、全面改革开放试验田、内陆对外开放新高地，在实施中部崛起战略和推进长江经济带发展中发挥示范作用"⟩
theorem rule_42a3bf1a96dd_3 (e : Evidence) :
    (review check_42a3bf1a96dd_3 e = .matched ↔
      e.scope check_42a3bf1a96dd_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_42a3bf1a96dd_3.conduct = .yes ∧ e.qualification check_42a3bf1a96dd_3.aspect check_42a3bf1a96dd_3.conduct = .yes) ∧
    (review check_42a3bf1a96dd_3 e = .wrongQualification ↔
      e.scope check_42a3bf1a96dd_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_42a3bf1a96dd_3.conduct = .yes ∧ e.qualification check_42a3bf1a96dd_3.aspect check_42a3bf1a96dd_3.conduct = .no) :=
  outcomes check_42a3bf1a96dd_3 e
example : tests check_42a3bf1a96dd_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十三条（节选）　省自贸办应当参照国际通行的营商环境评价指标，制定自贸试验区营商环境科学评价体系，委托第三方机构开展自贸试验区企业开办、施工许可、产权登记、信贷获取、投资者保护、纳税、破产清算等方面的评估，定期编制、发布自贸试验区营商环境报告。
义务限定核对·依据或标准
-/
def check_42a3bf1a96dd_53 : Rule :=
  ⟨"省自贸办应当", .basis, "参照国际通行的营商环境评价指标，制定自贸试验区营商环境科学评价体系，委托第三方机构开展自贸试验区企业开办、施工许可、产权登记、信贷获取、投资者保护、纳税、破产清算等方面的评估，定期编制、发布自贸试验区营商环境报告"⟩
theorem rule_42a3bf1a96dd_53 (e : Evidence) :
    (review check_42a3bf1a96dd_53 e = .matched ↔
      e.scope check_42a3bf1a96dd_53.context = .yes ∧ e.linked = .yes ∧
      e.action check_42a3bf1a96dd_53.conduct = .yes ∧ e.qualification check_42a3bf1a96dd_53.aspect check_42a3bf1a96dd_53.conduct = .yes) ∧
    (review check_42a3bf1a96dd_53 e = .wrongQualification ↔
      e.scope check_42a3bf1a96dd_53.context = .yes ∧ e.linked = .yes ∧
      e.action check_42a3bf1a96dd_53.conduct = .yes ∧ e.qualification check_42a3bf1a96dd_53.aspect check_42a3bf1a96dd_53.conduct = .no) :=
  outcomes check_42a3bf1a96dd_53 e
example : tests check_42a3bf1a96dd_53 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十一条（节选）　省人民代表大会会议期间应当运用现代信息技术等方式，为代表履职提供便利和服务。
义务限定核对·行为方式
-/
def check_84590a6880d3_21 : Rule :=
  ⟨"省人民代表大会会议期间应当", .means, "运用现代信息技术等方式，为代表履职提供便利和服务"⟩
theorem rule_84590a6880d3_21 (e : Evidence) :
    (review check_84590a6880d3_21 e = .matched ↔
      e.scope check_84590a6880d3_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_84590a6880d3_21.conduct = .yes ∧ e.qualification check_84590a6880d3_21.aspect check_84590a6880d3_21.conduct = .yes) ∧
    (review check_84590a6880d3_21 e = .wrongQualification ↔
      e.scope check_84590a6880d3_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_84590a6880d3_21.conduct = .yes ∧ e.qualification check_84590a6880d3_21.aspect check_84590a6880d3_21.conduct = .no) :=
  outcomes check_84590a6880d3_21 e
example : tests check_84590a6880d3_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第四条（节选）　全面深化改革应当坚持问题导向、科学决策，顶层设计、基层首创，立法引领、法治保障，统筹协调、循序渐进，公众满意、成果共享的原则。
义务限定核对·原则要求
-/
def check_48e33b1633c8_4 : Rule :=
  ⟨"全面深化改革应当", .principle, "坚持问题导向、科学决策，顶层设计、基层首创，立法引领、法治保障，统筹协调、循序渐进，公众满意、成果共享的原则"⟩
theorem rule_48e33b1633c8_4 (e : Evidence) :
    (review check_48e33b1633c8_4 e = .matched ↔
      e.scope check_48e33b1633c8_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_48e33b1633c8_4.conduct = .yes ∧ e.qualification check_48e33b1633c8_4.aspect check_48e33b1633c8_4.conduct = .yes) ∧
    (review check_48e33b1633c8_4 e = .wrongQualification ↔
      e.scope check_48e33b1633c8_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_48e33b1633c8_4.conduct = .yes ∧ e.qualification check_48e33b1633c8_4.aspect check_48e33b1633c8_4.conduct = .no) :=
  outcomes check_48e33b1633c8_4 e
example : tests check_48e33b1633c8_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十条（节选）　公共图书馆应当根据办馆宗旨和服务对象的需求，通过采购、接受交存或者捐赠等方式，依法收集并及时更新文献信息，优化馆藏文献信息结构。
义务限定核对·依据或标准
-/
def check_50741d75a530_20 : Rule :=
  ⟨"公共图书馆应当", .basis, "根据办馆宗旨和服务对象的需求，通过采购、接受交存或者捐赠等方式，依法收集并及时更新文献信息，优化馆藏文献信息结构"⟩
theorem rule_50741d75a530_20 (e : Evidence) :
    (review check_50741d75a530_20 e = .matched ↔
      e.scope check_50741d75a530_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_50741d75a530_20.conduct = .yes ∧ e.qualification check_50741d75a530_20.aspect check_50741d75a530_20.conduct = .yes) ∧
    (review check_50741d75a530_20 e = .wrongQualification ↔
      e.scope check_50741d75a530_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_50741d75a530_20.conduct = .yes ∧ e.qualification check_50741d75a530_20.aspect check_50741d75a530_20.conduct = .no) :=
  outcomes check_50741d75a530_20 e
example : tests check_50741d75a530_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十条（节选）　城市公交车辆和公路客运车辆应当按照指定的线路、地点行驶或者停靠。
义务限定核对·依据或标准
-/
def check_c95c89e21102_30 : Rule :=
  ⟨"城市公交车辆和公路客运车辆应当", .basis, "按照指定的线路、地点行驶或者停靠"⟩
theorem rule_c95c89e21102_30 (e : Evidence) :
    (review check_c95c89e21102_30 e = .matched ↔
      e.scope check_c95c89e21102_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_c95c89e21102_30.conduct = .yes ∧ e.qualification check_c95c89e21102_30.aspect check_c95c89e21102_30.conduct = .yes) ∧
    (review check_c95c89e21102_30 e = .wrongQualification ↔
      e.scope check_c95c89e21102_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_c95c89e21102_30.conduct = .yes ∧ e.qualification check_c95c89e21102_30.aspect check_c95c89e21102_30.conduct = .no) :=
  outcomes check_c95c89e21102_30 e
example : tests check_c95c89e21102_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三十五条（节选）　当选人数少于五人的，不足的名额应当在选举日起十五日内选出。
义务限定核对·时间地点或场合
-/
def check_a588f2b4c5d3_35 : Rule :=
  ⟨"当选人数少于五人的，不足的名额应当", .occasion, "在选举日起十五日内选出"⟩
theorem rule_a588f2b4c5d3_35 (e : Evidence) :
    (review check_a588f2b4c5d3_35 e = .matched ↔
      e.scope check_a588f2b4c5d3_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_a588f2b4c5d3_35.conduct = .yes ∧ e.qualification check_a588f2b4c5d3_35.aspect check_a588f2b4c5d3_35.conduct = .yes) ∧
    (review check_a588f2b4c5d3_35 e = .wrongQualification ↔
      e.scope check_a588f2b4c5d3_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_a588f2b4c5d3_35.conduct = .yes ∧ e.qualification check_a588f2b4c5d3_35.aspect check_a588f2b4c5d3_35.conduct = .no) :=
  outcomes check_a588f2b4c5d3_35 e
example : tests check_a588f2b4c5d3_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第三条（节选）　广播电视事业应当坚持以人民为中心，弘扬社会主义核心价值观，丰富人民群众精神文化生活。
义务限定核对·原则要求
-/
def check_361ff688f952_3 : Rule :=
  ⟨"广播电视事业应当", .principle, "坚持以人民为中心，弘扬社会主义核心价值观，丰富人民群众精神文化生活"⟩
theorem rule_361ff688f952_3 (e : Evidence) :
    (review check_361ff688f952_3 e = .matched ↔
      e.scope check_361ff688f952_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_361ff688f952_3.conduct = .yes ∧ e.qualification check_361ff688f952_3.aspect check_361ff688f952_3.conduct = .yes) ∧
    (review check_361ff688f952_3 e = .wrongQualification ↔
      e.scope check_361ff688f952_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_361ff688f952_3.conduct = .yes ∧ e.qualification check_361ff688f952_3.aspect check_361ff688f952_3.conduct = .no) :=
  outcomes check_361ff688f952_3 e
example : tests check_361ff688f952_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第三十三条（节选）　在清明节和烈士纪念日，剧院、电影院等演出、放映场所应当在演出、放映前播放缅怀纪念英雄烈士的公益宣传作品。
义务限定核对·时间地点或场合
-/
def check_ebb28f10c8a3_33 : Rule :=
  ⟨"在清明节和烈士纪念日，剧院、电影院等演出、放映场所应当", .occasion, "在演出、放映前播放缅怀纪念英雄烈士的公益宣传作品"⟩
theorem rule_ebb28f10c8a3_33 (e : Evidence) :
    (review check_ebb28f10c8a3_33 e = .matched ↔
      e.scope check_ebb28f10c8a3_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_ebb28f10c8a3_33.conduct = .yes ∧ e.qualification check_ebb28f10c8a3_33.aspect check_ebb28f10c8a3_33.conduct = .yes) ∧
    (review check_ebb28f10c8a3_33 e = .wrongQualification ↔
      e.scope check_ebb28f10c8a3_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_ebb28f10c8a3_33.conduct = .yes ∧ e.qualification check_ebb28f10c8a3_33.aspect check_ebb28f10c8a3_33.conduct = .no) :=
  outcomes check_ebb28f10c8a3_33 e
example : tests check_ebb28f10c8a3_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
