import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第十六条（节选）　市12345热线管理机构按照职权法定、属地管理、分级负责的原则转派工单，承办单位应当按要求办理并对办理结果负责。
并列行为核对
-/
def check_59eb8441898c_16 : Rule := ⟨"市12345热线管理机构按照职权法定、属地管理、分级负责的原则转派工单，承办单位", "按要求办理", .none, "对办理结果负责"⟩
theorem rule_59eb8441898c_16 (e : Evidence) :
    review check_59eb8441898c_16 e = .met ↔ fulfilled check_59eb8441898c_16 e :=
  met_iff check_59eb8441898c_16 e
example : tests check_59eb8441898c_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第十七条（节选）　市、县（市、区）城市管理行政主管部门负责制定牌匾标识设置规范，应当明确牌匾标识设置位置、规格、数量、安全等方面的基本要求，并向社会公布。
并列公开核对
-/
def check_551502af1f56_17 : Rule := ⟨"市、县（市、区）城市管理行政主管部门负责制定牌匾标识设置规范，", "明确牌匾标识设置位置、规格、数量、安全等方面的基本要求", .audience "向社会", "公布"⟩
theorem rule_551502af1f56_17 (e : Evidence) :
    review check_551502af1f56_17 e = .met ↔ fulfilled check_551502af1f56_17 e :=
  met_iff check_551502af1f56_17 e
example : tests check_551502af1f56_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第十条（节选）　停车场建设应当遵循法定程序，并按照相关规定开展工程竣工验收。
并列行为核对
-/
def check_70263bde4585_10 : Rule := ⟨"停车场建设", "遵循法定程序", .none, "按照相关规定开展工程竣工验收"⟩
theorem rule_70263bde4585_10 (e : Evidence) :
    review check_70263bde4585_10 e = .met ↔ fulfilled check_70263bde4585_10 e :=
  met_iff check_70263bde4585_10 e
example : tests check_70263bde4585_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第十七条（节选）　设置机械式停车设施，应当符合特种设备相关规定，确保使用安全，并按照规定定期接受检验。
并列行为核对
-/
def check_70263bde4585_17 : Rule := ⟨"设置机械式停车设施，", "符合特种设备相关规定，确保使用安全", .none, "按照规定定期接受检验"⟩
theorem rule_70263bde4585_17 (e : Evidence) :
    review check_70263bde4585_17 e = .met ↔ fulfilled check_70263bde4585_17 e :=
  met_iff check_70263bde4585_17 e
example : tests check_70263bde4585_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十八条（节选）　市、县（市、区）水行政主管部门应当依法编制水土保持规划并组织实施，
并列行为核对
-/
def check_cd8b0bce80e4_18 : Rule := ⟨"市、县（市、区）水行政主管部门", "依法编制水土保持规划", .none, "组织实施"⟩
theorem rule_cd8b0bce80e4_18 (e : Evidence) :
    review check_cd8b0bce80e4_18 e = .met ↔ fulfilled check_cd8b0bce80e4_18 e :=
  met_iff check_cd8b0bce80e4_18 e
example : tests check_cd8b0bce80e4_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八条（节选）　物业服务区域的划分应当综合考虑建设用地宗地范围、共用设施设备、建筑物规模、社区建设等因素，按照相对独立、便于服务的原则划定，并在物业服务区域内显著位置公示。
并列行为核对
-/
def check_653562bb8a03_8 : Rule := ⟨"物业服务区域的划分", "综合考虑建设用地宗地范围、共用设施设备、建筑物规模、社区建设等因素，按照相对独立、便于服务的原则划定", .none, "在物业服务区域内显著位置公示"⟩
theorem rule_653562bb8a03_8 (e : Evidence) :
    review check_653562bb8a03_8 e = .met ↔ fulfilled check_653562bb8a03_8 e :=
  met_iff check_653562bb8a03_8 e
example : tests check_653562bb8a03_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十条（节选）　市人民政府应当根据国民经济和社会发展规划、国土空间规划要求和主体功能定位编制生态文明建设规划并组织实施，
并列行为核对
-/
def check_5d7e0c0b3893_10 : Rule := ⟨"市人民政府", "根据国民经济和社会发展规划、国土空间规划要求和主体功能定位编制生态文明建设规划", .none, "组织实施"⟩
theorem rule_5d7e0c0b3893_10 (e : Evidence) :
    review check_5d7e0c0b3893_10 e = .met ↔ fulfilled check_5d7e0c0b3893_10 e :=
  met_iff check_5d7e0c0b3893_10 e
example : tests check_5d7e0c0b3893_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第十四条（节选）　人大街道工委应当组织制定本辖区的街道居民议事会议事细则，并报县（市、区）人大常委会备案。
并列行为核对
-/
def check_f027bfb22b4c_14 : Rule := ⟨"人大街道工委", "组织制定本辖区的街道居民议事会议事细则", .none, "报县（市、区）人大常委会备案"⟩
theorem rule_f027bfb22b4c_14 (e : Evidence) :
    review check_f027bfb22b4c_14 e = .met ↔ fulfilled check_f027bfb22b4c_14 e :=
  met_iff check_f027bfb22b4c_14 e
example : tests check_f027bfb22b4c_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
