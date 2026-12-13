import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第八条（节选）　下列场所和部位应当安装符合标准的技防产品或者技防系统：(一)广播、电视、电信、邮政等系统的重要部位；(二)国防科技工业重要产品的研制、生产场所；
按共同前提逐项核对前两项归属
-/
def check_6747831494dc_8 : Rule :=
  ⟨"下列场所和部位应当安装符合标准的技防产品或者技防系统", .member, "广播、电视、电信、邮政等系统的重要部位", "国防科技工业重要产品的研制、生产场所"⟩
theorem rule_6747831494dc_8 (e : Evidence) (i : Position) :
    review check_6747831494dc_8 e i = .listed ↔
    e.applies check_6747831494dc_8 i (words check_6747831494dc_8 i) = .yes ∧
    e.fact check_6747831494dc_8 i (words check_6747831494dc_8 i) = .yes :=
  positive_iff check_6747831494dc_8 e i
example : tests check_6747831494dc_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第二十八条（节选）　公安机关及其工作人员违反本条例规定滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；给当事人造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任：(一)指定技防产品的品牌、销售单位、安装单位和技防系统的设计单位、施工单位、维修单位的；(二)不履行或者不及时履行职责、发现违法行为不予查处的；
按共同前提逐项核对前两项归属
-/
def check_6747831494dc_28 : Rule :=
  ⟨"公安机关及其工作人员违反本条例规定滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；给当事人造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任", .member, "指定技防产品的品牌、销售单位、安装单位和技防系统的设计单位、施工单位、维修单位的", "不履行或者不及时履行职责、发现违法行为不予查处的"⟩
theorem rule_6747831494dc_28 (e : Evidence) (i : Position) :
    review check_6747831494dc_28 e i = .listed ↔
    e.applies check_6747831494dc_28 i (words check_6747831494dc_28 i) = .yes ∧
    e.fact check_6747831494dc_28 i (words check_6747831494dc_28 i) = .yes :=
  positive_iff check_6747831494dc_28 e i
example : tests check_6747831494dc_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十四条（节选）　除下列活动外，保护区核心保护区内禁止人为活动：（一）为保护保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动；（二）原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造；
按共同前提逐项核对前两项归属
-/
def check_f312c8f03281_24 : Rule :=
  ⟨"除下列活动外，保护区核心保护区内禁止人为活动", .member, "为保护保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动", "原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造"⟩
theorem rule_f312c8f03281_24 (e : Evidence) (i : Position) :
    review check_f312c8f03281_24 e i = .listed ↔
    e.applies check_f312c8f03281_24 i (words check_f312c8f03281_24 i) = .yes ∧
    e.fact check_f312c8f03281_24 i (words check_f312c8f03281_24 i) = .yes :=
  positive_iff check_f312c8f03281_24 e i
example : tests check_f312c8f03281_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第二十五条（节选）　造林绿化实行部门和单位分工负责制：（一）造林绿化重点工程，由旗县级以上人民政府统一规划并组织实施；（二）铁路公路两侧、江河两侧、湖泊水库周围的造林绿化，由有关主管部门负责；
按共同前提逐项核对前两项归属
-/
def check_b5fc6387a56f_25 : Rule :=
  ⟨"造林绿化实行部门和单位分工负责制", .member, "造林绿化重点工程，由旗县级以上人民政府统一规划并组织实施", "铁路公路两侧、江河两侧、湖泊水库周围的造林绿化，由有关主管部门负责"⟩
theorem rule_b5fc6387a56f_25 (e : Evidence) (i : Position) :
    review check_b5fc6387a56f_25 e i = .listed ↔
    e.applies check_b5fc6387a56f_25 i (words check_b5fc6387a56f_25 i) = .yes ∧
    e.fact check_b5fc6387a56f_25 i (words check_b5fc6387a56f_25 i) = .yes :=
  positive_iff check_b5fc6387a56f_25 e i
example : tests check_b5fc6387a56f_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第八条（节选）　电力线路设施的保护范围：（一）架空电力线路：杆塔、铁塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、登杆塔的爬梯和脚钉，导线跨越航道的保护设施、巡(保)线站、巡视检修专用道路、船舶和桥梁、标志牌及其有关辅助设施；（二）电力线缆线路：架空、地下、水底电力电缆和电缆联结装置，电缆管道、电缆隧道、电缆沟、电缆桥，电缆井、盖板、入孔、标石、水线标志牌及其有关辅助设施；
按共同前提逐项核对前两项归属
-/
def check_cf1ce8b61574_8 : Rule :=
  ⟨"电力线路设施的保护范围", .member, "架空电力线路：杆塔、铁塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、登杆塔的爬梯和脚钉，导线跨越航道的保护设施、巡(保)线站、巡视检修专用道路、船舶和桥梁、标志牌及其有关辅助设施", "电力线缆线路：架空、地下、水底电力电缆和电缆联结装置，电缆管道、电缆隧道、电缆沟、电缆桥，电缆井、盖板、入孔、标石、水线标志牌及其有关辅助设施"⟩
theorem rule_cf1ce8b61574_8 (e : Evidence) (i : Position) :
    review check_cf1ce8b61574_8 e i = .listed ↔
    e.applies check_cf1ce8b61574_8 i (words check_cf1ce8b61574_8 i) = .yes ∧
    e.fact check_cf1ce8b61574_8 i (words check_cf1ce8b61574_8 i) = .yes :=
  positive_iff check_cf1ce8b61574_8 e i
example : tests check_cf1ce8b61574_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
