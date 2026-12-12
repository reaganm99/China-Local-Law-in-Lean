import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十六条（节选）　向市人民代表大会提出法规案，应当同时提出法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_c3732a083d8c_16 : Rule := ⟨"向市人民代表大会提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_c3732a083d8c_16 (e : Evidence) :
    review check_c3732a083d8c_16 e = .met ↔ fulfilled check_c3732a083d8c_16 e :=
  met_iff check_c3732a083d8c_16 e
example : tests check_c3732a083d8c_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第二十一条（节选）　住宅物业管理区域内，业主、业主大会选聘物业服务人前，建设单位应当按照国家有关规定通过招投标方式选聘物业服务人进行前期物业管理，并签订书面物业管理服务合同。
并列行为核对
-/
def check_a0ee6a018fa7_21 : Rule := ⟨"住宅物业管理区域内，业主、业主大会选聘物业服务人前，建设单位", "按照国家有关规定通过招投标方式选聘物业服务人进行前期物业管理", .none, "签订书面物业管理服务合同"⟩
theorem rule_a0ee6a018fa7_21 (e : Evidence) :
    review check_a0ee6a018fa7_21 e = .met ↔ fulfilled check_a0ee6a018fa7_21 e :=
  met_iff check_a0ee6a018fa7_21 e
example : tests check_a0ee6a018fa7_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第三十二条（节选）　物业服务人要求提前解除物业服务合同，应当提前六十日告知业主委员会，按规定做好各项移交工作，并承担相应责任。
并列行为核对
-/
def check_a0ee6a018fa7_32 : Rule := ⟨"物业服务人要求提前解除物业服务合同，", "提前六十日告知业主委员会，按规定做好各项移交工作", .none, "承担相应责任"⟩
theorem rule_a0ee6a018fa7_32 (e : Evidence) :
    review check_a0ee6a018fa7_32 e = .met ↔ fulfilled check_a0ee6a018fa7_32 e :=
  met_iff check_a0ee6a018fa7_32 e
example : tests check_a0ee6a018fa7_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第二十一条（节选）　驾驶电动车上道路行驶，应当在指定位置安装号牌，并保持号牌清晰、完整，
并列行为核对
-/
def check_dd769864939c_21 : Rule := ⟨"驾驶电动车上道路行驶，", "在指定位置安装号牌", .none, "保持号牌清晰、完整"⟩
theorem rule_dd769864939c_21 (e : Evidence) :
    review check_dd769864939c_21 e = .met ↔ fulfilled check_dd769864939c_21 e :=
  met_iff check_dd769864939c_21 e
example : tests check_dd769864939c_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第十二条（节选）　瓜州县锁阳城遗址文物保护管理机构应当进行定期监测，并提出监测评估报告，
并列行为核对
-/
def check_a9636c9b0856_12 : Rule := ⟨"瓜州县锁阳城遗址文物保护管理机构", "进行定期监测", .none, "提出监测评估报告"⟩
theorem rule_a9636c9b0856_12 (e : Evidence) :
    review check_a9636c9b0856_12 e = .met ↔ fulfilled check_a9636c9b0856_12 e :=
  met_iff check_a9636c9b0856_12 e
example : tests check_a9636c9b0856_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当组织生态环境等部门，对饮用水水源地、饮用水源补给区、供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素，并采取相应的风险防范措施。
并列行为核对
-/
def check_0d34ae0a35ec_31 : Rule := ⟨"市、县（市、区）人民政府", "组织生态环境等部门，对饮用水水源地、饮用水源补给区、供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素", .none, "采取相应的风险防范措施"⟩
theorem rule_0d34ae0a35ec_31 (e : Evidence) :
    review check_0d34ae0a35ec_31 e = .met ↔ fulfilled check_0d34ae0a35ec_31 e :=
  met_iff check_0d34ae0a35ec_31 e
example : tests check_0d34ae0a35ec_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
