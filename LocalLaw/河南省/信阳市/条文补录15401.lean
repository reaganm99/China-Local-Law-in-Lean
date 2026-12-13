import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第十六条（节选）　城市绿化的建设责任按照下列规定确定：（一）公园绿地、广场用地由城市绿化行政主管部门负责；（二）防护绿地由管理单位负责；（三）附属绿地由所属单位负责；（四）区域绿地由城市绿化行政主管部门或者政府明确的相关单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_413eaeab29a8_16 : Rule :=
  ⟨"城市绿化的建设责任按照下列规定确定：", .candidate, ["公园绿地、广场用地由城市绿化行政主管部门负责", "防护绿地由管理单位负责", "附属绿地由所属单位负责", "区域绿地由城市绿化行政主管部门或者政府明确的相关单位负责"]⟩
theorem rule_413eaeab29a8_16 (e : Evidence) :
    confirmed check_413eaeab29a8_16 e = true ↔ e.sameCase = true ∧ e.common check_413eaeab29a8_16.head = .yes ∧
      (∃ s ∈ check_413eaeab29a8_16.items, matched check_413eaeab29a8_16 e s = true) ∧
      (requiresAll check_413eaeab29a8_16.mode = true → ∀ s ∈ check_413eaeab29a8_16.items, accounted check_413eaeab29a8_16 e s = true) :=
  confirmed_iff check_413eaeab29a8_16 e
set_option maxRecDepth 4096 in
example : tests check_413eaeab29a8_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第十七条（节选）　建设工程项目附属绿化工程的建设，适用下列规定：（一）建设单位向自然资源和规划部门报送建设工程设计方案时，同时报送附属绿化工程设计方案；（二）附属绿化工程设计方案按照基本建设程序审批时，城市绿化行政主管部门应当参加审查；（三）建设单位应当按照批准的附属绿化工程设计方案进行施工；（四）附属绿化工程竣工后，城市绿化行政主管部门应当对附属绿化工程是否符合设计方案进行核实。
连续编号分项核对·列举事项的分项归属
-/
def check_413eaeab29a8_17 : Rule :=
  ⟨"建设工程项目附属绿化工程的建设，适用下列规定：", .candidate, ["建设单位向自然资源和规划部门报送建设工程设计方案时，同时报送附属绿化工程设计方案", "附属绿化工程设计方案按照基本建设程序审批时，城市绿化行政主管部门应当参加审查", "建设单位应当按照批准的附属绿化工程设计方案进行施工", "附属绿化工程竣工后，城市绿化行政主管部门应当对附属绿化工程是否符合设计方案进行核实"]⟩
theorem rule_413eaeab29a8_17 (e : Evidence) :
    confirmed check_413eaeab29a8_17 e = true ↔ e.sameCase = true ∧ e.common check_413eaeab29a8_17.head = .yes ∧
      (∃ s ∈ check_413eaeab29a8_17.items, matched check_413eaeab29a8_17 e s = true) ∧
      (requiresAll check_413eaeab29a8_17.mode = true → ∀ s ∈ check_413eaeab29a8_17.items, accounted check_413eaeab29a8_17 e s = true) :=
  confirmed_iff check_413eaeab29a8_17 e
set_option maxRecDepth 4096 in
example : tests check_413eaeab29a8_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第二十一条（节选）　下列事项实行一件事一次办：（一）企业开办、生产经营、变更、注销等全生命周期相关政务服务事项；（二）个人出生、入学、就业、就医、婚育、退休、死亡等全生命周期相关政务服务事项；（三）不动产登记涉及的房产交易、税费缴纳、水电气联动过户等相关政务服务事项；（四）工程建设项目联合审批、踏勘、审图、测绘、验收等相关政务服务事项；（五）招标拍卖挂牌出让国有建设用地实行受让方缴清土地出让金及契税后交地即交不动产权证书；（六）新建商品房项目实行交房即交不动产权证书；（七）其他具备条件的政务服务事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1b4553b9c3f5_21 : Rule :=
  ⟨"下列事项实行一件事一次办：", .candidate, ["企业开办、生产经营、变更、注销等全生命周期相关政务服务事项", "个人出生、入学、就业、就医、婚育、退休、死亡等全生命周期相关政务服务事项", "不动产登记涉及的房产交易、税费缴纳、水电气联动过户等相关政务服务事项", "工程建设项目联合审批、踏勘、审图、测绘、验收等相关政务服务事项", "招标拍卖挂牌出让国有建设用地实行受让方缴清土地出让金及契税后交地即交不动产权证书", "新建商品房项目实行交房即交不动产权证书", "其他具备条件的政务服务事项"]⟩
theorem rule_1b4553b9c3f5_21 (e : Evidence) :
    confirmed check_1b4553b9c3f5_21 e = true ↔ e.sameCase = true ∧ e.common check_1b4553b9c3f5_21.head = .yes ∧
      (∃ s ∈ check_1b4553b9c3f5_21.items, matched check_1b4553b9c3f5_21 e s = true) ∧
      (requiresAll check_1b4553b9c3f5_21.mode = true → ∀ s ∈ check_1b4553b9c3f5_21.items, accounted check_1b4553b9c3f5_21 e s = true) :=
  confirmed_iff check_1b4553b9c3f5_21 e
set_option maxRecDepth 4096 in
example : tests check_1b4553b9c3f5_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
