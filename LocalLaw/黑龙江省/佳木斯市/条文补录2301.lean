import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第五十七条（节选）　提出法规案应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_90be3d8a3bbb_57 : Rule := ⟨"提出法规案", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_90be3d8a3bbb_57 (e : Evidence) :
    review check_90be3d8a3bbb_57 e = .met ↔ fulfilled check_90be3d8a3bbb_57 e :=
  met_iff check_90be3d8a3bbb_57 e
example : tests check_90be3d8a3bbb_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第十六条（节选）　在建筑物、构筑物、广告设施以及道路、广场、绿地等处设置霓虹灯、射灯等景观灯光设施的，设置单位应当加强维护和管理，保持设施完好，并按规定的时间开启和关闭。
并列行为核对
-/
def check_a084b2183d8e_16 : Rule := ⟨"在建筑物、构筑物、广告设施以及道路、广场、绿地等处设置霓虹灯、射灯等景观灯光设施的，设置单位", "加强维护和管理，保持设施完好", .none, "按规定的时间开启和关闭"⟩
theorem rule_a084b2183d8e_16 (e : Evidence) :
    review check_a084b2183d8e_16 e = .met ↔ fulfilled check_a084b2183d8e_16 e :=
  met_iff check_a084b2183d8e_16 e
example : tests check_a084b2183d8e_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第十三条（节选）　城乡规划行政主管部门应当严格审查建设工程项目绿地规划指标并监督实施。
并列行为核对
-/
def check_ef3f9f89286a_13 : Rule := ⟨"城乡规划行政主管部门", "严格审查建设工程项目绿地规划指标", .none, "监督实施"⟩
theorem rule_ef3f9f89286a_13 (e : Evidence) :
    review check_ef3f9f89286a_13 e = .met ↔ fulfilled check_ef3f9f89286a_13 e :=
  met_iff check_ef3f9f89286a_13 e
example : tests check_ef3f9f89286a_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第十六条（节选）　因特殊情况需在安全间距内铺设、维修地下管线的，管线管理单位应当事先告知城市绿化行政主管部门，并在城市绿化专业人员指导下挖掘。
并列行为核对
-/
def check_ef3f9f89286a_16 : Rule := ⟨"因特殊情况需在安全间距内铺设、维修地下管线的，管线管理单位", "事先告知城市绿化行政主管部门", .none, "在城市绿化专业人员指导下挖掘"⟩
theorem rule_ef3f9f89286a_16 (e : Evidence) :
    review check_ef3f9f89286a_16 e = .met ↔ fulfilled check_ef3f9f89286a_16 e :=
  met_iff check_ef3f9f89286a_16 e
example : tests check_ef3f9f89286a_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第二十八条（节选）　住宅物业的建设单位应当通过招投标的方式选聘物业服务企业提供前期物业管理服务，并签订前期物业服务合同；
并列行为核对
-/
def check_1e496df3e292_28 : Rule := ⟨"住宅物业的建设单位", "通过招投标的方式选聘物业服务企业提供前期物业管理服务", .none, "签订前期物业服务合同"⟩
theorem rule_1e496df3e292_28 (e : Evidence) :
    review check_1e496df3e292_28 e = .met ↔ fulfilled check_1e496df3e292_28 e :=
  met_iff check_1e496df3e292_28 e
example : tests check_1e496df3e292_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第五十条（节选）　场地占用费的收取和使用情况应当单独设账并向业主公布。
并列行为核对
-/
def check_1e496df3e292_50 : Rule := ⟨"场地占用费的收取和使用情况", "单独设账", .none, "向业主公布"⟩
theorem rule_1e496df3e292_50 (e : Evidence) :
    review check_1e496df3e292_50 e = .met ↔ fulfilled check_1e496df3e292_50 e :=
  met_iff check_1e496df3e292_50 e
example : tests check_1e496df3e292_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
