import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十八条（节选）　在文物普查中发现的古民居，尚有修复价值且未列入文物保护单位的，应当予以修复并依法列入文物保护单位。
并列依据核对
-/
def check_58af7047817d_28 : Rule := ⟨"在文物普查中发现的古民居，尚有修复价值且未列入文物保护单位的，", "予以修复", .legalBasis "依法", "列入文物保护单位"⟩
theorem rule_58af7047817d_28 (e : Evidence) :
    review check_58af7047817d_28 e = .met ↔ fulfilled check_58af7047817d_28 e :=
  met_iff check_58af7047817d_28 e
example : tests check_58af7047817d_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第三十四条（节选）　运输垃圾、渣土、砂石以及液体、散装货物的车辆应当保持车体整洁，采取密闭、覆盖等有效措施，防止遗撒、泄漏，并按照规定路线行驶。
并列行为核对
-/
def check_ba2e2f132241_34 : Rule := ⟨"运输垃圾、渣土、砂石以及液体、散装货物的车辆", "保持车体整洁，采取密闭、覆盖等有效措施，防止遗撒、泄漏", .none, "按照规定路线行驶"⟩
theorem rule_ba2e2f132241_34 (e : Evidence) :
    review check_ba2e2f132241_34 e = .met ↔ fulfilled check_ba2e2f132241_34 e :=
  met_iff check_ba2e2f132241_34 e
example : tests check_ba2e2f132241_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第十条（节选）　市、县人民政府应当确定永久保护绿地，建立永久绿地保护名录，向社会公布，并在永久保护绿地的显著位置设立告示牌。
并列行为核对
-/
def check_cf94f0279985_10 : Rule := ⟨"市、县人民政府", "确定永久保护绿地，建立永久绿地保护名录，向社会公布", .none, "在永久保护绿地的显著位置设立告示牌"⟩
theorem rule_cf94f0279985_10 (e : Evidence) :
    review check_cf94f0279985_10 e = .met ↔ fulfilled check_cf94f0279985_10 e :=
  met_iff check_cf94f0279985_10 e
example : tests check_cf94f0279985_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第三十一条（节选）　旅游经营者提供的商品和服务应当明码标价、质价相符，并符合保障人身、财产安全的要求。
并列行为核对
-/
def check_a488190405c7_31 : Rule := ⟨"旅游经营者提供的商品和服务", "明码标价、质价相符", .none, "符合保障人身、财产安全的要求"⟩
theorem rule_a488190405c7_31 (e : Evidence) :
    review check_a488190405c7_31 e = .met ↔ fulfilled check_a488190405c7_31 e :=
  met_iff check_a488190405c7_31 e
example : tests check_a488190405c7_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
