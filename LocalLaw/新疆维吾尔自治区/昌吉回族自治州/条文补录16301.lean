import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十四条（节选）　优质农产品生产者应当采取下列措施提升优质农产品质量：（一）改良土壤、轮作倒茬、秋翻冬灌、深耕除草、清除农作物病残体等农艺措施；（二）选用优良品种，运用精量播种、种肥分离等技术；
按引导语核对前两项义务
-/
def check_bc943311556c_14 : Rule :=
  ⟨"优质农产品生产者应当采取下列措施提升优质农产品质量", .must, "改良土壤、轮作倒茬、秋翻冬灌、深耕除草、清除农作物病残体等农艺措施", "选用优良品种，运用精量播种、种肥分离等技术"⟩
theorem rule_bc943311556c_14 (e : Evidence) (i : Position) :
    review check_bc943311556c_14 e i = .fulfilled ↔
    e.applies check_bc943311556c_14 i (words check_bc943311556c_14 i) = .yes ∧
    e.fact check_bc943311556c_14 i (words check_bc943311556c_14 i) = .yes :=
  positive_iff check_bc943311556c_14 e i
example : tests check_bc943311556c_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十二条（节选）　景区（点）应当根据最大承载量建设下列设施：（一）应当建设具备宣传推介、导游服务、咨询投诉、交通服务等功能的游客服务中心；（二）供水、排水、供电、通讯、医疗、金融服务设施；
按引导语核对前两项的归属
-/
def check_a4761baa7bf7_32 : Rule :=
  ⟨"景区（点）应当根据最大承载量建设下列设施", .member, "应当建设具备宣传推介、导游服务、咨询投诉、交通服务等功能的游客服务中心", "供水、排水、供电、通讯、医疗、金融服务设施"⟩
theorem rule_a4761baa7bf7_32 (e : Evidence) (i : Position) :
    review check_a4761baa7bf7_32 e i = .listed ↔
    e.applies check_a4761baa7bf7_32 i (words check_a4761baa7bf7_32 i) = .yes ∧
    e.fact check_a4761baa7bf7_32 i (words check_a4761baa7bf7_32 i) = .yes :=
  positive_iff check_a4761baa7bf7_32 e i
example : tests check_a4761baa7bf7_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第二十条（节选）　违反本条例第十六条规定的，由县（市）人民政府水行政主管部门责令限期安装，按照日最大取水能力计算的取水量计征相关费用，并按照下列规定予以处罚：（一）在规定期限内安装计量设施的，处十万元以上二十五万元以下罚款；（二）未在规定期限内安装计量设施的，处二十五万元以上五十万元以下罚款；
按引导语核对前两项的归属
-/
def check_775e4a0c3ed5_20 : Rule :=
  ⟨"违反本条例第十六条规定的，由县（市）人民政府水行政主管部门责令限期安装，按照日最大取水能力计算的取水量计征相关费用，并按照下列规定予以处罚", .member, "在规定期限内安装计量设施的，处十万元以上二十五万元以下罚款", "未在规定期限内安装计量设施的，处二十五万元以上五十万元以下罚款"⟩
theorem rule_775e4a0c3ed5_20 (e : Evidence) (i : Position) :
    review check_775e4a0c3ed5_20 e i = .listed ↔
    e.applies check_775e4a0c3ed5_20 i (words check_775e4a0c3ed5_20 i) = .yes ∧
    e.fact check_775e4a0c3ed5_20 i (words check_775e4a0c3ed5_20 i) = .yes :=
  positive_iff check_775e4a0c3ed5_20 e i
example : tests check_775e4a0c3ed5_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第六条（节选）　自治州、县（市）有关部门应当做好以下文明行为促进工作：（一）社会工作部门应当鼓励社会各方面力量参与志愿服务，并引导社会工作者发挥积极作用；（二）网信部门应当加强互联网信息内容管理和监督，协同相关部门及时制止和妥善处置网络不文明行为，推动网络文明建设；
按引导语核对前两项义务
-/
def check_99fc2cf806ac_6 : Rule :=
  ⟨"自治州、县（市）有关部门应当做好以下文明行为促进工作", .must, "社会工作部门应当鼓励社会各方面力量参与志愿服务，并引导社会工作者发挥积极作用", "网信部门应当加强互联网信息内容管理和监督，协同相关部门及时制止和妥善处置网络不文明行为，推动网络文明建设"⟩
theorem rule_99fc2cf806ac_6 (e : Evidence) (i : Position) :
    review check_99fc2cf806ac_6 e i = .fulfilled ↔
    e.applies check_99fc2cf806ac_6 i (words check_99fc2cf806ac_6 i) = .yes ∧
    e.fact check_99fc2cf806ac_6 i (words check_99fc2cf806ac_6 i) = .yes :=
  positive_iff check_99fc2cf806ac_6 e i
example : tests check_99fc2cf806ac_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十三条（节选）　重点规范下列不文明行为：（一）损坏公共设施，侵占公共绿地的；（二）在公共场所乱涂乱画乱刻，乱贴乱发小广告的；
按引导语核对前两项的归属
-/
def check_99fc2cf806ac_13 : Rule :=
  ⟨"重点规范下列不文明行为", .member, "损坏公共设施，侵占公共绿地的", "在公共场所乱涂乱画乱刻，乱贴乱发小广告的"⟩
theorem rule_99fc2cf806ac_13 (e : Evidence) (i : Position) :
    review check_99fc2cf806ac_13 e i = .listed ↔
    e.applies check_99fc2cf806ac_13 i (words check_99fc2cf806ac_13 i) = .yes ∧
    e.fact check_99fc2cf806ac_13 i (words check_99fc2cf806ac_13 i) = .yes :=
  positive_iff check_99fc2cf806ac_13 e i
example : tests check_99fc2cf806ac_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
