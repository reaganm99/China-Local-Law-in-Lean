import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第六条（节选）　刑事被害人或者其近亲属申请困难救助，应当向办案机关提交救助申请书，并如实提供有效身份、实际损害后果、未获得民事赔偿、保险机构赔偿、社会保障机构救助情况和特殊生活困难的证明。
明示并列义务同案核对
-/
def check_9a9de5683408_6 : Rule :=
  ⟨"刑事被害人或者其近亲属申请困难救助，应当", "向办案机关提交救助申请书", "如实提供有效身份、实际损害后果、未获得民事赔偿、保险机构赔偿、社会保障机构救助情况和特殊生活困难的证明"⟩
theorem rule_9a9de5683408_6 (e : Evidence) :
    review check_9a9de5683408_6 e = .both ↔ e.scope = .yes ∧ e.record check_9a9de5683408_6.first = .yes ∧
    e.record check_9a9de5683408_6.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_9a9de5683408_6 e
example : tests check_9a9de5683408_6 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十五条（节选）　应当有适当数量的妇女代表，并逐步提高妇女代表的比例。
明示并列义务同案核对
-/
def check_da67b11b6fa3_15 : Rule :=
  ⟨"应当", "有适当数量的妇女代表", "逐步提高妇女代表的比例"⟩
theorem rule_da67b11b6fa3_15 (e : Evidence) :
    review check_da67b11b6fa3_15 e = .both ↔ e.scope = .yes ∧ e.record check_da67b11b6fa3_15.first = .yes ∧
    e.record check_da67b11b6fa3_15.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_da67b11b6fa3_15 e
example : tests check_da67b11b6fa3_15 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十条（节选）　签订的承包或者联合合同、协议，必须有安全生产内容，并明确规定各自的责任。
明示并列义务同案核对
-/
def check_0e915245e41b_30 : Rule :=
  ⟨"签订的承包或者联合合同、协议，必须", "有安全生产内容", "明确规定各自的责任"⟩
theorem rule_0e915245e41b_30 (e : Evidence) :
    review check_0e915245e41b_30 e = .both ↔ e.scope = .yes ∧ e.record check_0e915245e41b_30.first = .yes ∧
    e.record check_0e915245e41b_30.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_0e915245e41b_30 e
example : tests check_0e915245e41b_30 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十一条（节选）　建设单位在工程竣工验收时，应当对建筑节能强制性标准进行查验，并在工程竣工验收报告中，
明示并列义务同案核对
-/
def check_cc38368cd389_21 : Rule :=
  ⟨"建设单位在工程竣工验收时，应当", "对建筑节能强制性标准进行查验", "在工程竣工验收报告中"⟩
theorem rule_cc38368cd389_21 (e : Evidence) :
    review check_cc38368cd389_21 e = .both ↔ e.scope = .yes ∧ e.record check_cc38368cd389_21.first = .yes ∧
    e.record check_cc38368cd389_21.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_cc38368cd389_21 e
example : tests check_cc38368cd389_21 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十二条（节选）　拒不执行的，通报有关主管部门，有关主管部门应当依法采取处理措施，并将结果书面通知审计机关。
明示并列义务同案核对
-/
def check_4cfc2a16b61d_22 : Rule :=
  ⟨"拒不执行的，通报有关主管部门，有关主管部门应当", "依法采取处理措施", "将结果书面通知审计机关"⟩
theorem rule_4cfc2a16b61d_22 (e : Evidence) :
    review check_4cfc2a16b61d_22 e = .both ↔ e.scope = .yes ∧ e.record check_4cfc2a16b61d_22.first = .yes ∧
    e.record check_4cfc2a16b61d_22.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_4cfc2a16b61d_22 e
example : tests check_4cfc2a16b61d_22 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十四条（节选）　政府投资或者以政府投资为主建设的公共建筑和其他大型公共建筑进行绿色改造的，应当同步安装与本地区建筑能耗监管信息系统联网的用能分项计量装置，并按要求接入建筑能耗监测平台；
明示并列义务同案核对
-/
def check_91cf92da8b5d_24 : Rule :=
  ⟨"政府投资或者以政府投资为主建设的公共建筑和其他大型公共建筑进行绿色改造的，应当", "同步安装与本地区建筑能耗监管信息系统联网的用能分项计量装置", "按要求接入建筑能耗监测平台"⟩
theorem rule_91cf92da8b5d_24 (e : Evidence) :
    review check_91cf92da8b5d_24 e = .both ↔ e.scope = .yes ∧ e.record check_91cf92da8b5d_24.first = .yes ∧
    e.record check_91cf92da8b5d_24.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_91cf92da8b5d_24 e
example : tests check_91cf92da8b5d_24 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十六条（节选）　重大建设工程和可能产生严重次生灾害的建设工程，应当按照国家和自治区的规定进行安全性评价，并根据地震工作主管部门确定的抗震设防要求进行抗震设防。
明示并列义务同案核对
-/
def check_32d46db29ecb_16 : Rule :=
  ⟨"重大建设工程和可能产生严重次生灾害的建设工程，应当", "按照国家和自治区的规定进行安全性评价", "根据地震工作主管部门确定的抗震设防要求进行抗震设防"⟩
theorem rule_32d46db29ecb_16 (e : Evidence) :
    review check_32d46db29ecb_16 e = .both ↔ e.scope = .yes ∧ e.record check_32d46db29ecb_16.first = .yes ∧
    e.record check_32d46db29ecb_16.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_32d46db29ecb_16 e
example : tests check_32d46db29ecb_16 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
