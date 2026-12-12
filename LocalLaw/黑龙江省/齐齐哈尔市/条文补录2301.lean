import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第三十一条（节选）　罚款应当使用省财政部门统一印制的票据并且按照有关罚缴分离的规定执行。
并列行为核对
-/
def check_e06515dc428c_31 : Rule := ⟨"罚款", "使用省财政部门统一印制的票据", .none, "按照有关罚缴分离的规定执行"⟩
theorem rule_e06515dc428c_31 (e : Evidence) :
    review check_e06515dc428c_31 e = .met ↔ fulfilled check_e06515dc428c_31 e :=
  met_iff check_e06515dc428c_31 e
example : tests check_e06515dc428c_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十七条（节选）　城市公共供水设施发生故障需要紧急抢修，城市供水单位应当先行组织抢修，并按照规定办理相关手续，
并列行为核对
-/
def check_1245f874bc44_17 : Rule := ⟨"城市公共供水设施发生故障需要紧急抢修，城市供水单位", "先行组织抢修", .none, "按照规定办理相关手续"⟩
theorem rule_1245f874bc44_17 (e : Evidence) :
    review check_1245f874bc44_17 e = .met ↔ fulfilled check_1245f874bc44_17 e :=
  met_iff check_1245f874bc44_17 e
example : tests check_1245f874bc44_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第七条（节选）　因特定用地条件限制，工程建设项目绿地面积占工程建设项目用地总面积的比例达不到规定标准的，建设单位应当按照城市绿化行政主管部门会同有关部门依法确定的地点和范围异地建设所缺面积的绿地，并承担建设费用。
并列行为核对
-/
def check_cfa8b89b2fd6_7 : Rule := ⟨"因特定用地条件限制，工程建设项目绿地面积占工程建设项目用地总面积的比例达不到规定标准的，建设单位", "按照城市绿化行政主管部门会同有关部门依法确定的地点和范围异地建设所缺面积的绿地", .none, "承担建设费用"⟩
theorem rule_cfa8b89b2fd6_7 (e : Evidence) :
    review check_cfa8b89b2fd6_7 e = .met ↔ fulfilled check_cfa8b89b2fd6_7 e :=
  met_iff check_cfa8b89b2fd6_7 e
example : tests check_cfa8b89b2fd6_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第七条（节选）　从事管道燃气、瓶装燃气、燃气汽车加气等经营活动的企业，应当依法取得县级以上燃气行政主管部门核发的燃气经营许可证，并在许可事项规定的范围内经营。
并列行为核对
-/
def check_4cbf957d3e1e_7 : Rule := ⟨"从事管道燃气、瓶装燃气、燃气汽车加气等经营活动的企业，", "依法取得县级以上燃气行政主管部门核发的燃气经营许可证", .none, "在许可事项规定的范围内经营"⟩
theorem rule_4cbf957d3e1e_7 (e : Evidence) :
    review check_4cbf957d3e1e_7 e = .met ↔ fulfilled check_4cbf957d3e1e_7 e :=
  met_iff check_4cbf957d3e1e_7 e
example : tests check_4cbf957d3e1e_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第三十九条（节选）　新建、改建、扩建的建设项目，应当按照有关规范和标准配套建设盲道、坡道等无障碍设施，并按照标准设置国际通用的无障碍标志。
并列行为核对
-/
def check_c2108b97db0c_39 : Rule := ⟨"新建、改建、扩建的建设项目，", "按照有关规范和标准配套建设盲道、坡道等无障碍设施", .none, "按照标准设置国际通用的无障碍标志"⟩
theorem rule_c2108b97db0c_39 (e : Evidence) :
    review check_c2108b97db0c_39 e = .met ↔ fulfilled check_c2108b97db0c_39 e :=
  met_iff check_c2108b97db0c_39 e
example : tests check_c2108b97db0c_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第四十条（节选）　公共服务机构和公共场所应当创造条件，为残疾人提供语音和文字提示、手语、盲文等信息交流服务，并提供优先服务和辅助性服务。
并列行为核对
-/
def check_c2108b97db0c_40 : Rule := ⟨"公共服务机构和公共场所", "创造条件，为残疾人提供语音和文字提示、手语、盲文等信息交流服务", .none, "提供优先服务和辅助性服务"⟩
theorem rule_c2108b97db0c_40 (e : Evidence) :
    review check_c2108b97db0c_40 e = .met ↔ fulfilled check_c2108b97db0c_40 e :=
  met_iff check_c2108b97db0c_40 e
example : tests check_c2108b97db0c_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十四条（节选）　各项收费应当按照物价部门批准的标准执行，并且在醒目的位置公示。
并列行为核对
-/
def check_4c6156388635_14 : Rule := ⟨"各项收费", "按照物价部门批准的标准执行", .none, "在醒目的位置公示"⟩
theorem rule_4c6156388635_14 (e : Evidence) :
    review check_4c6156388635_14 e = .met ↔ fulfilled check_4c6156388635_14 e :=
  met_iff check_4c6156388635_14 e
example : tests check_4c6156388635_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第十四条（节选）　从事犬类养殖、销售、举办犬类展览，以及开办为养犬服务的商店和医院，必须经限制养犬工作办公室批准，并依法办理工商行政管理登记。
并列依据核对
-/
def check_4db21f02bdcc_14 : Rule := ⟨"从事犬类养殖、销售、举办犬类展览，以及开办为养犬服务的商店和医院，", "经限制养犬工作办公室批准", .legalBasis "依法", "办理工商行政管理登记"⟩
theorem rule_4db21f02bdcc_14 (e : Evidence) :
    review check_4db21f02bdcc_14 e = .met ↔ fulfilled check_4db21f02bdcc_14 e :=
  met_iff check_4db21f02bdcc_14 e
example : tests check_4db21f02bdcc_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
