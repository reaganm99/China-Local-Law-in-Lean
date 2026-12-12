import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第十条（节选）　信访人在信访活动中，享有以下权利：（一）对国家机关及其工作人员提出建议、批评和意见；（二）了解信访工作制度及信访事项的办理程序；
列举前两项归类核对
-/
def check_b6b5b679d27a_10 : Rule :=
  ⟨"信访人在信访活动中，享有以下权利", .member, "对国家机关及其工作人员提出建议、批评和意见", "了解信访工作制度及信访事项的办理程序"⟩
theorem rule_b6b5b679d27a_10 (e : Evidence) (i : Position) :
    review check_b6b5b679d27a_10 e i = .listed ↔
    e.applies check_b6b5b679d27a_10 i (words check_b6b5b679d27a_10 i) = .yes ∧
    e.fact check_b6b5b679d27a_10 i (words check_b6b5b679d27a_10 i) = .yes :=
  positive_iff check_b6b5b679d27a_10 e i
example : tests check_b6b5b679d27a_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第十一条（节选）　信访人在信访活动中，履行以下义务：（一）遵守公共秩序，不得损害国家、社会、集体的利益和他人的合法权益；（二）诚实守信，提出信访事项应当客观真实，不得歪曲、捏造事实，不得诬告、陷害他人；
列举前两项归类核对
-/
def check_b6b5b679d27a_11 : Rule :=
  ⟨"信访人在信访活动中，履行以下义务", .member, "遵守公共秩序，不得损害国家、社会、集体的利益和他人的合法权益", "诚实守信，提出信访事项应当客观真实，不得歪曲、捏造事实，不得诬告、陷害他人"⟩
theorem rule_b6b5b679d27a_11 (e : Evidence) (i : Position) :
    review check_b6b5b679d27a_11 e i = .listed ↔
    e.applies check_b6b5b679d27a_11 i (words check_b6b5b679d27a_11 i) = .yes ∧
    e.fact check_b6b5b679d27a_11 i (words check_b6b5b679d27a_11 i) = .yes :=
  positive_iff check_b6b5b679d27a_11 e i
example : tests check_b6b5b679d27a_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第十三条（节选）　基本公共法律服务包括：（一）公共法律服务平台等基本公共法律服务网络提供；（二）法治宣传教育；
列举前两项归类核对
-/
def check_0c30386814eb_13 : Rule :=
  ⟨"基本公共法律服务包括", .member, "公共法律服务平台等基本公共法律服务网络提供", "法治宣传教育"⟩
theorem rule_0c30386814eb_13 (e : Evidence) (i : Position) :
    review check_0c30386814eb_13 e i = .listed ↔
    e.applies check_0c30386814eb_13 i (words check_0c30386814eb_13 i) = .yes ∧
    e.fact check_0c30386814eb_13 i (words check_0c30386814eb_13 i) = .yes :=
  positive_iff check_0c30386814eb_13 e i
example : tests check_0c30386814eb_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第二十九条（节选）　居家社区养老服务主要包括下列内容：（一）生活照料、餐饮配送、保洁助浴、辅助出行、日间托养等日常服务；（二）健康管理、家庭照护、康复护理、安宁疗护等健康支持服务；
列举前两项归类核对
-/
def check_56e31841522b_29 : Rule :=
  ⟨"居家社区养老服务主要包括下列内容", .member, "生活照料、餐饮配送、保洁助浴、辅助出行、日间托养等日常服务", "健康管理、家庭照护、康复护理、安宁疗护等健康支持服务"⟩
theorem rule_56e31841522b_29 (e : Evidence) (i : Position) :
    review check_56e31841522b_29 e i = .listed ↔
    e.applies check_56e31841522b_29 i (words check_56e31841522b_29 i) = .yes ∧
    e.fact check_56e31841522b_29 i (words check_56e31841522b_29 i) = .yes :=
  positive_iff check_56e31841522b_29 e i
example : tests check_56e31841522b_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第十七条（节选）　农业综合开发资金包括：（一）国家和省安排的农业综合开发财政资金；（二）设区的市、开发县投入国家、省农业综合开发项目的财政资金；
列举前两项归类核对
-/
def check_10687ce7411d_17 : Rule :=
  ⟨"农业综合开发资金包括", .member, "国家和省安排的农业综合开发财政资金", "设区的市、开发县投入国家、省农业综合开发项目的财政资金"⟩
theorem rule_10687ce7411d_17 (e : Evidence) (i : Position) :
    review check_10687ce7411d_17 e i = .listed ↔
    e.applies check_10687ce7411d_17 i (words check_10687ce7411d_17 i) = .yes ∧
    e.fact check_10687ce7411d_17 i (words check_10687ce7411d_17 i) = .yes :=
  positive_iff check_10687ce7411d_17 e i
example : tests check_10687ce7411d_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第二十一条（节选）　农村扶贫开发资金主要包括：（一）中央和地方财政安排的扶贫资金；（二）国家机关筹集的扶贫资金；
列举前两项归类核对
-/
def check_bd0e0ea9d2b9_21 : Rule :=
  ⟨"农村扶贫开发资金主要包括", .member, "中央和地方财政安排的扶贫资金", "国家机关筹集的扶贫资金"⟩
theorem rule_bd0e0ea9d2b9_21 (e : Evidence) (i : Position) :
    review check_bd0e0ea9d2b9_21 e i = .listed ↔
    e.applies check_bd0e0ea9d2b9_21 i (words check_bd0e0ea9d2b9_21 i) = .yes ∧
    e.fact check_bd0e0ea9d2b9_21 i (words check_bd0e0ea9d2b9_21 i) = .yes :=
  positive_iff check_bd0e0ea9d2b9_21 e i
example : tests check_bd0e0ea9d2b9_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三条（节选）　历史文化名城、名镇和历史文化保护区的保护内容主要是：（一）城镇整体空间环境，包括古城格局、整体风貌、城镇空间环境等；（二）历史街区和地下文物埋藏区；
列举前两项归类核对
-/
def check_2890a8c09f0c_3 : Rule :=
  ⟨"历史文化名城、名镇和历史文化保护区的保护内容主要是", .member, "城镇整体空间环境，包括古城格局、整体风貌、城镇空间环境等", "历史街区和地下文物埋藏区"⟩
theorem rule_2890a8c09f0c_3 (e : Evidence) (i : Position) :
    review check_2890a8c09f0c_3 e i = .listed ↔
    e.applies check_2890a8c09f0c_3 i (words check_2890a8c09f0c_3 i) = .yes ∧
    e.fact check_2890a8c09f0c_3 i (words check_2890a8c09f0c_3 i) = .yes :=
  positive_iff check_2890a8c09f0c_3 e i
example : tests check_2890a8c09f0c_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第十六条（节选）　编制历史文化名城、名镇和历史文化保护区保护规划，应当遵循以下原则：（一）保护和延续历史文化的风貌特点，继承发扬传统特色文化，从城镇整体风貌上确定城镇功能的改善、用地布局的调整、空间形态的保护等；（二）根据历史文化遗存的性质、形态、分布和空间环境等特点，确定保护原则和工作重点，挖掘和研究传统文化内涵，保护和利用人文资源；
列举前两项分别核对
-/
def check_2890a8c09f0c_16 : Rule :=
  ⟨"编制历史文化名城、名镇和历史文化保护区保护规划，应当遵循以下原则", .must, "保护和延续历史文化的风貌特点，继承发扬传统特色文化，从城镇整体风貌上确定城镇功能的改善、用地布局的调整、空间形态的保护等", "根据历史文化遗存的性质、形态、分布和空间环境等特点，确定保护原则和工作重点，挖掘和研究传统文化内涵，保护和利用人文资源"⟩
theorem rule_2890a8c09f0c_16 (e : Evidence) (i : Position) :
    review check_2890a8c09f0c_16 e i = .fulfilled ↔
    e.applies check_2890a8c09f0c_16 i (words check_2890a8c09f0c_16 i) = .yes ∧
    e.fact check_2890a8c09f0c_16 i (words check_2890a8c09f0c_16 i) = .yes :=
  positive_iff check_2890a8c09f0c_16 e i
example : tests check_2890a8c09f0c_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第五条（节选）　县级以上地方人民政府负责地方志工作的机构（以下简称地方志工作机构）主管本行政区域的地方志工作，履行以下职责：（一）组织、指导、检查和督促地方志工作；（二）组织编纂地方志；
列举前两项归类核对
-/
def check_d1b8ff1eb0d5_5 : Rule :=
  ⟨"县级以上地方人民政府负责地方志工作的机构（以下简称地方志工作机构）主管本行政区域的地方志工作，履行以下职责", .member, "组织、指导、检查和督促地方志工作", "组织编纂地方志"⟩
theorem rule_d1b8ff1eb0d5_5 (e : Evidence) (i : Position) :
    review check_d1b8ff1eb0d5_5 e i = .listed ↔
    e.applies check_d1b8ff1eb0d5_5 i (words check_d1b8ff1eb0d5_5 i) = .yes ∧
    e.fact check_d1b8ff1eb0d5_5 i (words check_d1b8ff1eb0d5_5 i) = .yes :=
  positive_iff check_d1b8ff1eb0d5_5 e i
example : tests check_d1b8ff1eb0d5_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第十条（节选）　地方各级国家农业技术推广机构除应当履行《中华人民共和国农业技术推广法》规定的公益性职责外，还应当做好下列工作：（一）组织推广农业废弃物综合利用、病死的畜禽和水生动物的无害化处理技术；（二）指导农业技术服务站点、农业社会化服务组织和农民技术人员开展农业技术推广活动；
列举前两项分别核对
-/
def check_ca67efd60384_10 : Rule :=
  ⟨"地方各级国家农业技术推广机构除应当履行《中华人民共和国农业技术推广法》规定的公益性职责外，还应当做好下列工作", .must, "组织推广农业废弃物综合利用、病死的畜禽和水生动物的无害化处理技术", "指导农业技术服务站点、农业社会化服务组织和农民技术人员开展农业技术推广活动"⟩
theorem rule_ca67efd60384_10 (e : Evidence) (i : Position) :
    review check_ca67efd60384_10 e i = .fulfilled ↔
    e.applies check_ca67efd60384_10 i (words check_ca67efd60384_10 i) = .yes ∧
    e.fact check_ca67efd60384_10 i (words check_ca67efd60384_10 i) = .yes :=
  positive_iff check_ca67efd60384_10 e i
example : tests check_ca67efd60384_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第十六条（节选）　县级以上地方语言文字工作部门负责管理和监督本行政区域内国家通用语言文字的使用，其主要职责是：（一）负责组织实施国家通用语言文字的法律、法规和规章；（二）制定推广、使用国家通用语言文字的工作规划并组织实施；
列举前两项归类核对
-/
def check_19eec91bc319_16 : Rule :=
  ⟨"县级以上地方语言文字工作部门负责管理和监督本行政区域内国家通用语言文字的使用，其主要职责是", .member, "负责组织实施国家通用语言文字的法律、法规和规章", "制定推广、使用国家通用语言文字的工作规划并组织实施"⟩
theorem rule_19eec91bc319_16 (e : Evidence) (i : Position) :
    review check_19eec91bc319_16 e i = .listed ↔
    e.applies check_19eec91bc319_16 i (words check_19eec91bc319_16 i) = .yes ∧
    e.fact check_19eec91bc319_16 i (words check_19eec91bc319_16 i) = .yes :=
  positive_iff check_19eec91bc319_16 e i
example : tests check_19eec91bc319_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第九条（节选）　村民委员会的主要职责：（一）宣传宪法、法律、法规，宣传党和国家政策，支持和推动村民自觉履行法定义务，遵守并组织实施村民自治章程、村规民约，推进村民主法治建设，维护村民合法权益；（二）召集村民会议和村民代表会议，执行村民会议和村民代表会议的决定，并向其报告工作；
列举前两项归类核对
-/
def check_390bd60ff713_9 : Rule :=
  ⟨"村民委员会的主要职责", .member, "宣传宪法、法律、法规，宣传党和国家政策，支持和推动村民自觉履行法定义务，遵守并组织实施村民自治章程、村规民约，推进村民主法治建设，维护村民合法权益", "召集村民会议和村民代表会议，执行村民会议和村民代表会议的决定，并向其报告工作"⟩
theorem rule_390bd60ff713_9 (e : Evidence) (i : Position) :
    review check_390bd60ff713_9 e i = .listed ↔
    e.applies check_390bd60ff713_9 i (words check_390bd60ff713_9 i) = .yes ∧
    e.fact check_390bd60ff713_9 i (words check_390bd60ff713_9 i) = .yes :=
  positive_iff check_390bd60ff713_9 e i
example : tests check_390bd60ff713_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第十二条（节选）　村民会议依照法律、法规规定选举、罢免村民委员会成员，并行使下列职权：（一）听取并审议村民委员会工作报告、村财务收支情况报告，评议村民委员会成员、村务监督委员会成员的工作；（二）制定、修改村民自治章程、村规民约；
列举前两项归类核对
-/
def check_390bd60ff713_12 : Rule :=
  ⟨"村民会议依照法律、法规规定选举、罢免村民委员会成员，并行使下列职权", .member, "听取并审议村民委员会工作报告、村财务收支情况报告，评议村民委员会成员、村务监督委员会成员的工作", "制定、修改村民自治章程、村规民约"⟩
theorem rule_390bd60ff713_12 (e : Evidence) (i : Position) :
    review check_390bd60ff713_12 e i = .listed ↔
    e.applies check_390bd60ff713_12 i (words check_390bd60ff713_12 i) = .yes ∧
    e.fact check_390bd60ff713_12 i (words check_390bd60ff713_12 i) = .yes :=
  positive_iff check_390bd60ff713_12 e i
example : tests check_390bd60ff713_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第二十八条（节选）　村务监督委员会的主要职责：（一）监督村民会议和村民代表会议的决定的执行情况；（二）监督村民委员会等村级组织依法履行职责的情况；
列举前两项归类核对
-/
def check_390bd60ff713_28 : Rule :=
  ⟨"村务监督委员会的主要职责", .member, "监督村民会议和村民代表会议的决定的执行情况", "监督村民委员会等村级组织依法履行职责的情况"⟩
theorem rule_390bd60ff713_28 (e : Evidence) (i : Position) :
    review check_390bd60ff713_28 e i = .listed ↔
    e.applies check_390bd60ff713_28 i (words check_390bd60ff713_28 i) = .yes ∧
    e.fact check_390bd60ff713_28 i (words check_390bd60ff713_28 i) = .yes :=
  positive_iff check_390bd60ff713_28 e i
example : tests check_390bd60ff713_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第四十五条（节选）　市场监督管理部门在查处涉嫌违法广告和广告活动时，依法行使下列职权：（一）询问涉嫌违法广告和广告活动的广告主、广告经营者、广告发布者以及广告代言人等其他广告参与者，对有关单位或者个人进行调查；（二）查阅、复制与涉嫌违法广告和广告活动有关的合同、发票、账册、文件、广告作品和其他资料；
列举前两项归类核对
-/
def check_48cf6f57df5d_45 : Rule :=
  ⟨"市场监督管理部门在查处涉嫌违法广告和广告活动时，依法行使下列职权", .member, "询问涉嫌违法广告和广告活动的广告主、广告经营者、广告发布者以及广告代言人等其他广告参与者，对有关单位或者个人进行调查", "查阅、复制与涉嫌违法广告和广告活动有关的合同、发票、账册、文件、广告作品和其他资料"⟩
theorem rule_48cf6f57df5d_45 (e : Evidence) (i : Position) :
    review check_48cf6f57df5d_45 e i = .listed ↔
    e.applies check_48cf6f57df5d_45 i (words check_48cf6f57df5d_45 i) = .yes ∧
    e.fact check_48cf6f57df5d_45 i (words check_48cf6f57df5d_45 i) = .yes :=
  positive_iff check_48cf6f57df5d_45 e i
example : tests check_48cf6f57df5d_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第八条（节选）　水上搜救中心主要职责包括：（一）编制水上搜寻救助应急预案；（二）对本地水上搜寻救助力量进行业务指导；
列举前两项归类核对
-/
def check_87c1b1e47fd8_8 : Rule :=
  ⟨"水上搜救中心主要职责包括", .member, "编制水上搜寻救助应急预案", "对本地水上搜寻救助力量进行业务指导"⟩
theorem rule_87c1b1e47fd8_8 (e : Evidence) (i : Position) :
    review check_87c1b1e47fd8_8 e i = .listed ↔
    e.applies check_87c1b1e47fd8_8 i (words check_87c1b1e47fd8_8 i) = .yes ∧
    e.fact check_87c1b1e47fd8_8 i (words check_87c1b1e47fd8_8 i) = .yes :=
  positive_iff check_87c1b1e47fd8_8 e i
example : tests check_87c1b1e47fd8_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第四条（节选）　社会保险基金监督是对社会保险基金收支、管理和投资运营全过程进行的监督，监督事项主要包括：（一）社会保险基金财务、会计制度执行情况；（二）社会保险基金预算编制、调整、执行和决算情况；
列举前两项归类核对
-/
def check_c4ffbea6240c_4 : Rule :=
  ⟨"社会保险基金监督是对社会保险基金收支、管理和投资运营全过程进行的监督，监督事项主要包括", .member, "社会保险基金财务、会计制度执行情况", "社会保险基金预算编制、调整、执行和决算情况"⟩
theorem rule_c4ffbea6240c_4 (e : Evidence) (i : Position) :
    review check_c4ffbea6240c_4 e i = .listed ↔
    e.applies check_c4ffbea6240c_4 i (words check_c4ffbea6240c_4 i) = .yes ∧
    e.fact check_c4ffbea6240c_4 i (words check_c4ffbea6240c_4 i) = .yes :=
  positive_iff check_c4ffbea6240c_4 e i
example : tests check_c4ffbea6240c_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第十四条（节选）　县级以上地方人民代表大会常务委员会应当将下列事项向本级人民代表大会代表通报并向社会公布：（一）本级人民政府对社会保险基金收支、管理、投资运营以及监督检查情况的专项工作报告；（二）本级人民代表大会常务委员会对专项工作报告的审议意见或者决议；
列举前两项分别核对
-/
def check_c4ffbea6240c_14 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会应当将下列事项向本级人民代表大会代表通报并向社会公布", .must, "本级人民政府对社会保险基金收支、管理、投资运营以及监督检查情况的专项工作报告", "本级人民代表大会常务委员会对专项工作报告的审议意见或者决议"⟩
theorem rule_c4ffbea6240c_14 (e : Evidence) (i : Position) :
    review check_c4ffbea6240c_14 e i = .fulfilled ↔
    e.applies check_c4ffbea6240c_14 i (words check_c4ffbea6240c_14 i) = .yes ∧
    e.fact check_c4ffbea6240c_14 i (words check_c4ffbea6240c_14 i) = .yes :=
  positive_iff check_c4ffbea6240c_14 e i
example : tests check_c4ffbea6240c_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第二十四条（节选）　社会保险行政部门应当会同财政部门定期对下列事项进行现场监督检查：（一）社会保险基金资产完整情况；（二）收入户和支出户资金划转财政专户情况；
列举前两项分别核对
-/
def check_c4ffbea6240c_24 : Rule :=
  ⟨"社会保险行政部门应当会同财政部门定期对下列事项进行现场监督检查", .must, "社会保险基金资产完整情况", "收入户和支出户资金划转财政专户情况"⟩
theorem rule_c4ffbea6240c_24 (e : Evidence) (i : Position) :
    review check_c4ffbea6240c_24 e i = .fulfilled ↔
    e.applies check_c4ffbea6240c_24 i (words check_c4ffbea6240c_24 i) = .yes ∧
    e.fact check_c4ffbea6240c_24 i (words check_c4ffbea6240c_24 i) = .yes :=
  positive_iff check_c4ffbea6240c_24 e i
example : tests check_c4ffbea6240c_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第二十五条（节选）　社会保险行政部门应当会同税务机关定期对下列事项进行现场监督检查：（一）参保单位、参保人员申报、缴纳社会保险费以及欠缴情况；（二）社会保险经办机构、社会保险费征收机构核定、征收和划拨社会保险费情况；
列举前两项分别核对
-/
def check_c4ffbea6240c_25 : Rule :=
  ⟨"社会保险行政部门应当会同税务机关定期对下列事项进行现场监督检查", .must, "参保单位、参保人员申报、缴纳社会保险费以及欠缴情况", "社会保险经办机构、社会保险费征收机构核定、征收和划拨社会保险费情况"⟩
theorem rule_c4ffbea6240c_25 (e : Evidence) (i : Position) :
    review check_c4ffbea6240c_25 e i = .fulfilled ↔
    e.applies check_c4ffbea6240c_25 i (words check_c4ffbea6240c_25 i) = .yes ∧
    e.fact check_c4ffbea6240c_25 i (words check_c4ffbea6240c_25 i) = .yes :=
  positive_iff check_c4ffbea6240c_25 e i
example : tests check_c4ffbea6240c_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第四十四条（节选）　依法主动公开的信息主要包括：（一）社会保险基金收支政策；（二）社会保险缴费基数和费率；
列举前两项归类核对
-/
def check_c4ffbea6240c_44 : Rule :=
  ⟨"依法主动公开的信息主要包括", .member, "社会保险基金收支政策", "社会保险缴费基数和费率"⟩
theorem rule_c4ffbea6240c_44 (e : Evidence) (i : Position) :
    review check_c4ffbea6240c_44 e i = .listed ↔
    e.applies check_c4ffbea6240c_44 i (words check_c4ffbea6240c_44 i) = .yes ∧
    e.fact check_c4ffbea6240c_44 i (words check_c4ffbea6240c_44 i) = .yes :=
  positive_iff check_c4ffbea6240c_44 e i
example : tests check_c4ffbea6240c_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第十一条（节选）　社会科学普及的主要形式包括：（一）举办社会科学普及讲座、报告会、研习班，组织相关的展览、咨询、竞赛和考察交流；（二）研发、生产社会科学普及宣传产品，制作和发布社会科学普及公益广告；
列举前两项归类核对
-/
def check_7c737ddaa256_11 : Rule :=
  ⟨"社会科学普及的主要形式包括", .member, "举办社会科学普及讲座、报告会、研习班，组织相关的展览、咨询、竞赛和考察交流", "研发、生产社会科学普及宣传产品，制作和发布社会科学普及公益广告"⟩
theorem rule_7c737ddaa256_11 (e : Evidence) (i : Position) :
    review check_7c737ddaa256_11 e i = .listed ↔
    e.applies check_7c737ddaa256_11 i (words check_7c737ddaa256_11 i) = .yes ∧
    e.fact check_7c737ddaa256_11 i (words check_7c737ddaa256_11 i) = .yes :=
  positive_iff check_7c737ddaa256_11 e i
example : tests check_7c737ddaa256_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十四条（节选）　科普工作的形式包括：（一）举办科普讲座、专题报告、研讨会和科技成果、科普作品展示会；（二）举办科技咨询、服务、信息发布和示范活动；
列举前两项归类核对
-/
def check_612dcd9a0340_14 : Rule :=
  ⟨"科普工作的形式包括", .member, "举办科普讲座、专题报告、研讨会和科技成果、科普作品展示会", "举办科技咨询、服务、信息发布和示范活动"⟩
theorem rule_612dcd9a0340_14 (e : Evidence) (i : Position) :
    review check_612dcd9a0340_14 e i = .listed ↔
    e.applies check_612dcd9a0340_14 i (words check_612dcd9a0340_14 i) = .yes ∧
    e.fact check_612dcd9a0340_14 i (words check_612dcd9a0340_14 i) = .yes :=
  positive_iff check_612dcd9a0340_14 e i
example : tests check_612dcd9a0340_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第四十四条（节选）　证据包括：（一）书证；（二）物证；
列举前两项归类核对
-/
def check_9058c6e11002_44 : Rule :=
  ⟨"证据包括", .member, "书证", "物证"⟩
theorem rule_9058c6e11002_44 (e : Evidence) (i : Position) :
    review check_9058c6e11002_44 e i = .listed ↔
    e.applies check_9058c6e11002_44 i (words check_9058c6e11002_44 i) = .yes ∧
    e.fact check_9058c6e11002_44 i (words check_9058c6e11002_44 i) = .yes :=
  positive_iff check_9058c6e11002_44 e i
example : tests check_9058c6e11002_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十九条（节选）　行政机关应当在政务服务大厅等场所和官方网站向社会公布行政给付的内容，包括：（一）给付事项；（二）给付依据；
列举前两项归类核对
-/
def check_9058c6e11002_89 : Rule :=
  ⟨"行政机关应当在政务服务大厅等场所和官方网站向社会公布行政给付的内容，包括", .member, "给付事项", "给付依据"⟩
theorem rule_9058c6e11002_89 (e : Evidence) (i : Position) :
    review check_9058c6e11002_89 e i = .listed ↔
    e.applies check_9058c6e11002_89 i (words check_9058c6e11002_89 i) = .yes ∧
    e.fact check_9058c6e11002_89 i (words check_9058c6e11002_89 i) = .yes :=
  positive_iff check_9058c6e11002_89 e i
example : tests check_9058c6e11002_89 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十五条（节选）　行政机关应当在政务服务大厅等场所和官方网站向社会公布行政征收的内容，包括：（一）征收事项；（二）征收目的和依据；
列举前两项归类核对
-/
def check_9058c6e11002_95 : Rule :=
  ⟨"行政机关应当在政务服务大厅等场所和官方网站向社会公布行政征收的内容，包括", .member, "征收事项", "征收目的和依据"⟩
theorem rule_9058c6e11002_95 (e : Evidence) (i : Position) :
    review check_9058c6e11002_95 e i = .listed ↔
    e.applies check_9058c6e11002_95 i (words check_9058c6e11002_95 i) = .yes ∧
    e.fact check_9058c6e11002_95 i (words check_9058c6e11002_95 i) = .yes :=
  positive_iff check_9058c6e11002_95 e i
example : tests check_9058c6e11002_95 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十六条（节选）　行政机关应当在政务服务大厅等场所和官方网站向社会公布行政征用的内容，包括：（一）征用事项；（二）征用目的和依据；
列举前两项归类核对
-/
def check_9058c6e11002_96 : Rule :=
  ⟨"行政机关应当在政务服务大厅等场所和官方网站向社会公布行政征用的内容，包括", .member, "征用事项", "征用目的和依据"⟩
theorem rule_9058c6e11002_96 (e : Evidence) (i : Position) :
    review check_9058c6e11002_96 e i = .listed ↔
    e.applies check_9058c6e11002_96 i (words check_9058c6e11002_96 i) = .yes ∧
    e.fact check_9058c6e11002_96 i (words check_9058c6e11002_96 i) = .yes :=
  positive_iff check_9058c6e11002_96 e i
example : tests check_9058c6e11002_96 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百条（节选）　行政机关应当在政务服务大厅等场所和官方网站向社会公布行政确认的内容，包括：（一）确认事项；（二）确认依据；
列举前两项归类核对
-/
def check_9058c6e11002_100 : Rule :=
  ⟨"行政机关应当在政务服务大厅等场所和官方网站向社会公布行政确认的内容，包括", .member, "确认事项", "确认依据"⟩
theorem rule_9058c6e11002_100 (e : Evidence) (i : Position) :
    review check_9058c6e11002_100 e i = .listed ↔
    e.applies check_9058c6e11002_100 i (words check_9058c6e11002_100 i) = .yes ∧
    e.fact check_9058c6e11002_100 i (words check_9058c6e11002_100 i) = .yes :=
  positive_iff check_9058c6e11002_100 e i
example : tests check_9058c6e11002_100 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百二十五条（节选）　行政机关应当在政务服务大厅等场所和官方网站向社会公布行政奖励的内容，包括：（一）奖励事项；（二）奖励依据；
列举前两项归类核对
-/
def check_9058c6e11002_125 : Rule :=
  ⟨"行政机关应当在政务服务大厅等场所和官方网站向社会公布行政奖励的内容，包括", .member, "奖励事项", "奖励依据"⟩
theorem rule_9058c6e11002_125 (e : Evidence) (i : Position) :
    review check_9058c6e11002_125 e i = .listed ↔
    e.applies check_9058c6e11002_125 i (words check_9058c6e11002_125 i) = .yes ∧
    e.fact check_9058c6e11002_125 i (words check_9058c6e11002_125 i) = .yes :=
  positive_iff check_9058c6e11002_125 e i
example : tests check_9058c6e11002_125 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十条（节选）　对财政活动的监督包括下列内容：（一）财税法律、法规和政策执行情况；（二）一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算的管理情况；
列举前两项归类核对
-/
def check_4f7a9ca15ba2_10 : Rule :=
  ⟨"对财政活动的监督包括下列内容", .member, "财税法律、法规和政策执行情况", "一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算的管理情况"⟩
theorem rule_4f7a9ca15ba2_10 (e : Evidence) (i : Position) :
    review check_4f7a9ca15ba2_10 e i = .listed ↔
    e.applies check_4f7a9ca15ba2_10 i (words check_4f7a9ca15ba2_10 i) = .yes ∧
    e.fact check_4f7a9ca15ba2_10 i (words check_4f7a9ca15ba2_10 i) = .yes :=
  positive_iff check_4f7a9ca15ba2_10 e i
example : tests check_4f7a9ca15ba2_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十一条（节选）　对财务活动的监督包括下列内容：（一）财务制度以及相关内部控制制度建立和执行情况；（二）筹资、投资、营运、分配等财务活动情况；
列举前两项归类核对
-/
def check_4f7a9ca15ba2_11 : Rule :=
  ⟨"对财务活动的监督包括下列内容", .member, "财务制度以及相关内部控制制度建立和执行情况", "筹资、投资、营运、分配等财务活动情况"⟩
theorem rule_4f7a9ca15ba2_11 (e : Evidence) (i : Position) :
    review check_4f7a9ca15ba2_11 e i = .listed ↔
    e.applies check_4f7a9ca15ba2_11 i (words check_4f7a9ca15ba2_11 i) = .yes ∧
    e.fact check_4f7a9ca15ba2_11 i (words check_4f7a9ca15ba2_11 i) = .yes :=
  positive_iff check_4f7a9ca15ba2_11 e i
example : tests check_4f7a9ca15ba2_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十二条（节选）　对会计活动的监督包括下列内容：（一）会计账簿的设置情况；（二）会计凭证、会计账簿、财务会计报告和其他会计资料的真实性、完整性；
列举前两项归类核对
-/
def check_4f7a9ca15ba2_12 : Rule :=
  ⟨"对会计活动的监督包括下列内容", .member, "会计账簿的设置情况", "会计凭证、会计账簿、财务会计报告和其他会计资料的真实性、完整性"⟩
theorem rule_4f7a9ca15ba2_12 (e : Evidence) (i : Position) :
    review check_4f7a9ca15ba2_12 e i = .listed ↔
    e.applies check_4f7a9ca15ba2_12 i (words check_4f7a9ca15ba2_12 i) = .yes ∧
    e.fact check_4f7a9ca15ba2_12 i (words check_4f7a9ca15ba2_12 i) = .yes :=
  positive_iff check_4f7a9ca15ba2_12 e i
example : tests check_4f7a9ca15ba2_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第四条（节选）　本条例规定保护的野生动物，包括：（一）国务院公布的国家重点保护野生动物；（二）省人民政府公布的省重点保护野生动物；
列举前两项归类核对
-/
def check_cb938474e9d3_4 : Rule :=
  ⟨"本条例规定保护的野生动物，包括", .member, "国务院公布的国家重点保护野生动物", "省人民政府公布的省重点保护野生动物"⟩
theorem rule_cb938474e9d3_4 (e : Evidence) (i : Position) :
    review check_cb938474e9d3_4 e i = .listed ↔
    e.applies check_cb938474e9d3_4 i (words check_cb938474e9d3_4 i) = .yes ∧
    e.fact check_cb938474e9d3_4 i (words check_cb938474e9d3_4 i) = .yes :=
  positive_iff check_cb938474e9d3_4 e i
example : tests check_cb938474e9d3_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二十四条（节选）　行政首长负责制的主要内容：（一）贯彻实施国家有关防洪的法律、法规和政策，组织制订本地区有关防洪措施；（二）建立健全本地区防汛指挥机构及其常设办事机构；
列举前两项归类核对
-/
def check_3744af96fb70_24 : Rule :=
  ⟨"行政首长负责制的主要内容", .member, "贯彻实施国家有关防洪的法律、法规和政策，组织制订本地区有关防洪措施", "建立健全本地区防汛指挥机构及其常设办事机构"⟩
theorem rule_3744af96fb70_24 (e : Evidence) (i : Position) :
    review check_3744af96fb70_24 e i = .listed ↔
    e.applies check_3744af96fb70_24 i (words check_3744af96fb70_24 i) = .yes ∧
    e.fact check_3744af96fb70_24 i (words check_3744af96fb70_24 i) = .yes :=
  positive_iff check_3744af96fb70_24 e i
example : tests check_3744af96fb70_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二十六条（节选）　县级以上地方人民政府防汛指挥机构的主要职责是：（一）在上级防汛指挥机构和本级人民政府的领导下，指挥本地区的防汛抗洪工作，协调处理有关问题；（二）负责实施本地区的汛前检查和清障，督促有关部门及时处理影响安全度汛的有关问题；
列举前两项归类核对
-/
def check_3744af96fb70_26 : Rule :=
  ⟨"县级以上地方人民政府防汛指挥机构的主要职责是", .member, "在上级防汛指挥机构和本级人民政府的领导下，指挥本地区的防汛抗洪工作，协调处理有关问题", "负责实施本地区的汛前检查和清障，督促有关部门及时处理影响安全度汛的有关问题"⟩
theorem rule_3744af96fb70_26 (e : Evidence) (i : Position) :
    review check_3744af96fb70_26 e i = .listed ↔
    e.applies check_3744af96fb70_26 i (words check_3744af96fb70_26 i) = .yes ∧
    e.fact check_3744af96fb70_26 i (words check_3744af96fb70_26 i) = .yes :=
  positive_iff check_3744af96fb70_26 e i
example : tests check_3744af96fb70_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
