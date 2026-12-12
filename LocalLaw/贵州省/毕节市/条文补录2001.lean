import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第二十条（节选）　禁止实施下列影响乡村环境卫生的行为：（一）随意倾倒、抛撒、堆放或者焚烧生活垃圾；（二）向河流、湖泊、水库、溪流、河塘、沟渠、道路等直接排放粪便、污水以及丢弃畜禽尸体；（三）向指定场所以外的乡村转移、倾倒、填埋城市生活垃圾、建筑垃圾等；（四）在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的；（五）损毁或者擅自停用、占用、拆除、移动乡村环境卫生设施；（六）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_a2992bc77491_20 : Rule := ⟨.prohibition, "禁止实施下列影响乡村环境卫生的行为：", ["随意倾倒、抛撒、堆放或者焚烧生活垃圾", "向河流、湖泊、水库、溪流、河塘、沟渠、道路等直接排放粪便、污水以及丢弃畜禽尸体", "向指定场所以外的乡村转移、倾倒、填埋城市生活垃圾、建筑垃圾等", "在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的", "损毁或者擅自停用、占用、拆除、移动乡村环境卫生设施", "法律、法规禁止的其他行为"]⟩
theorem rule_a2992bc77491_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2992bc77491_20.items[k]? = some s) (a : eligible e s) :
    review check_a2992bc77491_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a2992bc77491_20 e k s h a
example : tests check_a2992bc77491_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第二十一条（节选）　县级以上人民政府应当加强下列乡村环境卫生基础设施建设：（一）垃圾、污水处理设施；（二）供水、供电设施；（三）公共厕所；（四）通村、通组、连户道路硬化；（五）畜禽粪污、畜禽尸体处理设施；（六）农业生产资料包装、薄膜等废弃物及农作物秸秆处理设施；（七）其他与乡村环境卫生有关的基础设施。
清单义务适用
-/
def check_a2992bc77491_21 : Rule := ⟨.duty, "县级以上人民政府应当加强下列乡村环境卫生基础设施建设：", ["垃圾、污水处理设施", "供水、供电设施", "公共厕所", "通村、通组、连户道路硬化", "畜禽粪污、畜禽尸体处理设施", "农业生产资料包装、薄膜等废弃物及农作物秸秆处理设施", "其他与乡村环境卫生有关的基础设施"]⟩
theorem rule_a2992bc77491_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2992bc77491_21.items[k]? = some s) (a : eligible e s) :
    review check_a2992bc77491_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2992bc77491_21 e k s h a
example : tests check_a2992bc77491_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第三条（节选）　制定地方性法规应当遵循以下原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导；（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；（三）符合宪法的规定、原则和精神，不得与宪法、法律、行政法规和省地方性法规相抵触，依照法定权限和程序，维护社会主义法制的统一、尊严、权威；（四）坚持和发展全过程人民民主，体现人民意志，保障人民多形式、多途径参与立法活动，尊重和保障人权，保障和促进社会公平正义；（五）适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；（六）倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；（七）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用；（八）法规规范应当明确、具体，从本市实际出发，突出地方特色，具有实施性、补充性、探索性。
清单义务适用
-/
def check_637dda4ef60e_3 : Rule := ⟨.duty, "制定地方性法规应当遵循以下原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念", "符合宪法的规定、原则和精神，不得与宪法、法律、行政法规和省地方性法规相抵触，依照法定权限和程序，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，体现人民意志，保障人民多形式、多途径参与立法活动，尊重和保障人权，保障和促进社会公平正义", "适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任", "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设", "适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用", "法规规范应当明确、具体，从本市实际出发，突出地方特色，具有实施性、补充性、探索性"]⟩
theorem rule_637dda4ef60e_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_637dda4ef60e_3.items[k]? = some s) (a : eligible e s) :
    review check_637dda4ef60e_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_637dda4ef60e_3 e k s h a
example : tests check_637dda4ef60e_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第十七条（节选）　法规草案的起草，应当符合以下要求：（一）不得与上位法相抵触；（二）与本市地方性法规相协调；（三）行政许可、行政强制、行政处罚依法设置；（四）规定明确、具体、便于实施；（五）符合立法技术规范。
清单义务适用
-/
def check_637dda4ef60e_17 : Rule := ⟨.duty, "法规草案的起草，应当符合以下要求：", ["不得与上位法相抵触", "与本市地方性法规相协调", "行政许可、行政强制、行政处罚依法设置", "规定明确、具体、便于实施", "符合立法技术规范"]⟩
theorem rule_637dda4ef60e_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_637dda4ef60e_17.items[k]? = some s) (a : eligible e s) :
    review check_637dda4ef60e_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_637dda4ef60e_17 e k s h a
example : tests check_637dda4ef60e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第十七条（节选）　业主在物业管理活动中，依法履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内共有部分的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主共同决定和业主大会授权业主委员会或者物业管理委员会作出的决定；（四）按照国家和省的有关规定交存维修资金；（五）按照物业服务合同的约定支付物业费；（六）配合物业服务人执行政府依法实施的应急处置措施和其他管理措施；（七）法律、法规规定的其他义务。
清单义务适用
-/
def check_b1a783e046e3_17 : Rule := ⟨.duty, "业主在物业管理活动中，依法履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内共有部分的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主共同决定和业主大会授权业主委员会或者物业管理委员会作出的决定", "按照国家和省的有关规定交存维修资金", "按照物业服务合同的约定支付物业费", "配合物业服务人执行政府依法实施的应急处置措施和其他管理措施", "法律、法规规定的其他义务"]⟩
theorem rule_b1a783e046e3_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_b1a783e046e3_17.items[k]? = some s) (a : eligible e s) :
    review check_b1a783e046e3_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b1a783e046e3_17 e k s h a
example : tests check_b1a783e046e3_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
