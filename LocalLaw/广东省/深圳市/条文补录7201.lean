import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十条（节选）　义工服务组织建立义工登记制度。
制度建设动作核对
-/
def check_859ead5dff3e_10 : Rule :=
  ⟨"义工服务", .stated, "组织", .establish, none, "义工登记制度"⟩
theorem rule_859ead5dff3e_10 (e : Evidence) :
    review check_859ead5dff3e_10 e = .matched ↔ confirmed check_859ead5dff3e_10 e :=
  matched_iff check_859ead5dff3e_10 e
example : tests check_859ead5dff3e_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第八条（节选）　市、区人民政府和有关部门实行安全管理行政责任制度。
制度运行与推行核对
-/
def check_622b7411ad0a_8 : Rule :=
  ⟨"市、区人民政府和有关部门", .stated, "", .operate, none, "安全管理行政责任制度"⟩
theorem rule_622b7411ad0a_8 (e : Evidence) :
    review check_622b7411ad0a_8 e = .matched ↔ confirmed check_622b7411ad0a_8 e :=
  matched_iff check_622b7411ad0a_8 e
example : tests check_622b7411ad0a_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第七条（节选）　政府推行工程担保与工程保险制度。
制度运行与推行核对
-/
def check_0fff5969e256_7 : Rule :=
  ⟨"政府", .stated, "", .promote, none, "工程担保与工程保险制度"⟩
theorem rule_0fff5969e256_7 (e : Evidence) :
    review check_0fff5969e256_7 e = .matched ↔ confirmed check_0fff5969e256_7 e :=
  matched_iff check_0fff5969e256_7 e
example : tests check_0fff5969e256_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十七条（节选）　市、区主管部门应当建立和完善生活垃圾分类管理监督检查制度，
制度建立和完善分项核对
-/
def check_c9757f2a337c_57 : Rule :=
  ⟨"市、区主管部门", .duty, "", .establish, (some .improve), "生活垃圾分类管理监督检查制度"⟩
theorem rule_c9757f2a337c_57 (e : Evidence) :
    review check_c9757f2a337c_57 e = .matched ↔ confirmed check_c9757f2a337c_57 e :=
  matched_iff check_c9757f2a337c_57 e
example : tests check_c9757f2a337c_57 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第九条（节选）　节约用水实行居民生活用户和单位用户分类管理。
制度运行与推行核对
-/
def check_cbe905faf8ac_9 : Rule :=
  ⟨"节约用水", .stated, "", .operate, none, "居民生活用户和单位用户分类管理"⟩
theorem rule_cbe905faf8ac_9 (e : Evidence) :
    review check_cbe905faf8ac_9 e = .matched ↔ confirmed check_cbe905faf8ac_9 e :=
  matched_iff check_cbe905faf8ac_9 e
example : tests check_cbe905faf8ac_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
